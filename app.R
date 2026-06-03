library(shiny)
library(shinythemes)

ui<-fluidPage(theme = shinytheme("united"),
              navbarPage("BMI Adult Calculator",
                         tabPanel("Home",
                                  sidebarPanel(
                                    HTML("<h3>Input parameters</h4>"),
                                    sliderInput("height",
                                                label = "Height",
                                                value = 167,
                                                min = 45,
                                                max = 300),
                                    sliderInput("weight",
                                                label = "Weight",
                                                value = 65,
                                                min = 50,
                                                max = 131),
                                    actionButton("submitbutton",
                                                 "Submit",
                                                 class="btn btn-primary")
                                  ),
                                  mainPanel(
                                    tags$label(h3('status/output')),
                                    verbatimTextOutput('contents'),
                                    tableOutput('tabledata')
                                  )
                         ),
                         
                         )
              )

server<-function(input,output,session){
  
  datasetInput<-reactive({
    bmi<-input$weight/((input$height/100)*(input$height/100))
    bmi<-data.frame(bmi)
    names(bmi)<-"BMI"
    print(bmi)
  })
  
  output$contents<-renderPrint({
    if(input$submitbutton>0){
      isolate("Calculation completed")
    } else {
      return("Server processing the Adult BMI, kindly wait....")
    }
  })
  
  output$tabledata<-renderTable({
    if(input$submitbutton>0) {
      isolate(datasetInput())
    }
  })
}

shinyApp(ui = ui, server = server)