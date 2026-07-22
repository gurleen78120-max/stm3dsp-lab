library(shiny)

ui <- fluidPage(
  titlePanel("Simple counter application"),
  
  sidebarLayout(
    sidebarPanel(
      numericInput("step", "Increment/decrement amount:", value = 1, min = 1),
      actionButton("inc", "Increment"),
      actionButton("dec", "Decrement"),
      actionButton("reset", "Reset"),
      
      numericInput("set_value", "Set count to:", value = 0),
      actionButton("set", "Set")
    ),
    
    mainPanel(
      h3("Current count:"),
      textOutput("count")
    )
  )
)

server <- function(input, output, session) {
  # TODO: Create reactiveVal to store the count
  # Create reactiveVal to store the count
  counter <- reactiveVal(0)
  
  # TODO: Define an observer to update count based on button clicks
  # Define an observer to update count based on button clicks
  observeEvent(input$inc, {
    counter(counter() + input$step)
  })
  
  # Define an observer to decrease count when Decrement is clicked
  # Prevent the counter from going below zero
  observeEvent(input$dec, {
    new_value <- counter() - input$step
    counter(max(0, new_value))
  })
  
  # Define an observer to reset count to 0 when Reset is clicked
  observeEvent(input$reset, {
    counter(0)
  })
  
  # Define an observer to set the count to a specific value when Set is clicked
  observeEvent(input$set, {
    counter(input$set_value)
  })
  
  # TODO: Render the current count
  # Render the current count
  output$count <- renderText({
    counter()
  })
}

shinyApp(ui, server)