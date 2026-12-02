
library(shiny)
library(tidyverse)

niwot_colors <- c(
  dark_green = "#245447",
  forest = "#39745B",
  sage = "#91AE91",
  light_green = "#DCE8D5",
  gold = "#D9A441",
  brown = "#9B7653"
)

bacteria <- readRDS("niwot_bacteria_clean.RDS")
fungi <- readRDS("niwot_fungi_clean.RDS")
diversity <- readRDS("niwot_diversity.RDS")


microbes <- bind_rows(bacteria, fungi)




ui <- fluidPage(
  
  titlePanel("Niwot Ridge Soil Microbial Communities"),
  tags$head(
    tags$style(HTML("
    body {
      background-color: #F4F6F0;
      color: #263B32;
      font-family: Arial, sans-serif;
    }

    .well {
      background-color: #E4EDE2;
      border: 1px solid #C4D5C2;
    }

    h1, h2, h3 {
      color: #245447;
      font-weight: bold;
    }

    .control-label {
      color: #245447;
      font-weight: bold;
    }
  "))
  ),
  
  sidebarLayout(
    
    sidebarPanel(
      
      selectInput(
        "microbe",
        "Select microbial group:",
        choices = c("Bacteria", "Fungi")
      ),
      
      selectInput(
        "rank",
        "Select taxonomic rank:",
        choices = c("phylum", "class", "order", "family", "genus"),
        selected = "phylum"
      ),
      
      selectInput(
        "plot",
        "Select sampling plot:",
        choices = c("All plots")
      ),
      
      dateRangeInput(
        "dates",
        "Select sampling date range:",
        start = min(microbes$collectDate, na.rm = TRUE),
        end = max(microbes$collectDate, na.rm = TRUE),
        min = min(microbes$collectDate, na.rm = TRUE),
        max = max(microbes$collectDate, na.rm = TRUE)
      )
      
    ),
    
    mainPanel(
      
      h3("Microbial Community Composition"),
      plotOutput("composition_plot"),
      
      hr(),
      
      h3("Microbial Diversity"),
      plotOutput("diversity_plot"),
      
      hr(),
      
      h3("Most Abundant Taxa"),
      tableOutput("taxa_table")
      
    )
  )
)



server <- function(input, output, session) {
  

  selected_data <- reactive({
    
    microbes %>%
      filter(
        microbial_group == input$microbe,
        taxonomic_rank == input$rank
      )
  })
  

  observeEvent(input$microbe, {
    
    available_plots <- microbes %>%
      filter(microbial_group == input$microbe) %>%
      distinct(plotID) %>%
      arrange(plotID) %>%
      pull(plotID)
    
    updateSelectInput(
      session,
      "plot",
      choices = c("All plots", available_plots),
      selected = "All plots"
    )
  })
  

  filtered_data <- reactive({
    
    data <- selected_data()
    

    if (input$plot != "All plots") {
      data <- data %>%
        filter(plotID == input$plot)
    }
    

    data <- data %>%
      filter(
        collectDate >= input$dates[1],
        collectDate <= input$dates[2]
      )
    
    data
  })

  output$composition_plot <- renderPlot({
    
    plot_data <- filtered_data() %>%
      group_by(taxon) %>%
      summarise(
        mean_relative_abundance = mean(relative_abundance, na.rm = TRUE),
        .groups = "drop"
      ) %>%
      slice_max(
        order_by = mean_relative_abundance,
        n = 15
      )
    
    ggplot(
      plot_data,
      aes(
        x = reorder(taxon, mean_relative_abundance),
        y = mean_relative_abundance
      )
    ) +
      geom_col(fill = "#39745B", color = "#245447") +
      coord_flip() +
      labs(
        x = "Taxon",
        y = "Mean relative abundance",
        title = paste(
          "Top 15",
          input$microbe,
          "taxa at the",
          input$rank,
          "level"
        )
      ) +
      theme_minimal()
  })
  

  output$diversity_plot <- renderPlot({
    
    diversity_data <- diversity %>%
      filter(
        microbial_group == input$microbe,
        taxonomic_rank == input$rank
      )
    
    if (input$plot != "All plots") {
      diversity_data <- diversity_data %>%
        filter(plotID == input$plot)
    }
    diversity_data <- diversity_data %>%
      filter(
        collectDate >= input$dates[1],
        collectDate <= input$dates[2]
      )
    ggplot(
      diversity_data,
      aes(
        x = plotID,
        y = shannon_diversity
      )
    ) +
      geom_boxplot(
        fill = "#91AE91",
        color = "#245447",
        alpha = 0.85
      ) +
      labs(
        x = "Sampling plot",
        y = "Shannon diversity",
        title = "Microbial Diversity Across Sampling Plots"
      ) +
      theme_minimal() +
      theme(
        axis.text.x = element_text(
          angle = 45,
          hjust = 1
        )
      )
  })
  

  output$taxa_table <- renderTable({
    
    filtered_data() %>%
      group_by(taxon) %>%
      summarise(
        mean_relative_abundance = mean(
          relative_abundance,
          na.rm = TRUE
        ),
        .groups = "drop"
      ) %>%
      arrange(desc(mean_relative_abundance)) %>%
      slice_head(n = 15)
  })
}

shinyApp(ui = ui, server = server)
