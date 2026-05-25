# =========================================================
# SK FINTECH - ENTERPRISE CREDIT RISK PLATFORM
# FULL PROFESSIONAL UI / WEBSITE
# BACKEND LOGIC UNCHANGED
# =========================================================

library(shiny)
library(bslib)
library(randomForest)
library(caret)

# =========================================================
# MODEL LOADING
# =========================================================
if (file.exists("rf_model_balanced.rds")) {
  rf_model_balanced <- readRDS("rf_model_balanced.rds")
}

# =========================================================
# UI
# =========================================================
ui <- fluidPage(
  
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly",
    primary = "#0F172A",
    secondary = "#1E293B",
    base_font = font_google("Poppins")
  ),
  
  tags$head(
    
    tags$link(
      rel = "stylesheet",
      href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"
    ),
    
    tags$style(HTML("

    body{
      background:#F8FAFC;
      font-family:'Poppins',sans-serif;
      overflow-x:hidden;
    }

    /* =====================================================
       NAVBAR
    ===================================================== */

    .navbar-custom{
      background:rgba(15,23,42,0.92);
      backdrop-filter:blur(12px);
      padding:18px 60px;
      border-bottom:1px solid rgba(255,255,255,0.08);
    }

    .brand-logo{
      width:52px;
      height:52px;
      border-radius:16px;
      background:linear-gradient(135deg,#3B82F6,#2563EB);
      display:flex;
      align-items:center;
      justify-content:center;
      color:white;
      font-size:22px;
      font-weight:800;
      box-shadow:0 8px 20px rgba(37,99,235,0.4);
    }

    .brand-text{
      color:white;
      margin-left:14px;
    }

    .brand-text h2{
      margin:0;
      font-size:22px;
      font-weight:700;
    }

    .brand-text p{
      margin:0;
      font-size:11px;
      opacity:0.7;
      letter-spacing:1px;
    }

    .nav-links{
      display:flex;
      gap:35px;
      align-items:center;
    }

    .nav-links a{
      color:#E2E8F0;
      text-decoration:none;
      font-size:14px;
      font-weight:500;
      transition:0.3s;
    }

    .nav-links a:hover{
      color:#60A5FA;
    }

    /* =====================================================
       HERO SECTION
    ===================================================== */

    .hero-section{
      min-height:92vh;
      background:
      linear-gradient(rgba(15,23,42,0.78), rgba(15,23,42,0.82)),
      url('https://images.unsplash.com/photo-1554224155-6726b3ff858f?q=80&w=1974&auto=format&fit=crop');
      background-size:cover;
      background-position:center;
      display:flex;
      align-items:center;
      padding:0 80px;
      border-radius:0 0 40px 40px;
    }

    .hero-content{
      max-width:700px;
      color:white;
    }

    .hero-badge{
      display:inline-block;
      padding:10px 18px;
      background:rgba(59,130,246,0.18);
      border:1px solid rgba(255,255,255,0.1);
      border-radius:50px;
      margin-bottom:22px;
      color:#BFDBFE;
      font-size:13px;
      letter-spacing:1px;
    }

    .hero-title{
      font-size:68px;
      font-weight:800;
      line-height:1.1;
      margin-bottom:24px;
    }

    .hero-title span{
      color:#60A5FA;
    }

    .hero-subtitle{
      color:#CBD5E1;
      font-size:18px;
      line-height:1.9;
      margin-bottom:35px;
      max-width:650px;
    }

    .hero-buttons{
      display:flex;
      gap:18px;
      flex-wrap:wrap;
    }

    .btn-primary-custom{
      background:linear-gradient(135deg,#2563EB,#1D4ED8);
      color:white;
      border:none;
      padding:16px 28px;
      border-radius:14px;
      font-weight:600;
      box-shadow:0 12px 30px rgba(37,99,235,0.35);
      transition:0.3s;
      text-decoration:none;
    }

    .btn-primary-custom:hover{
      transform:translateY(-3px);
      color:white;
    }

    .btn-secondary-custom{
      border:1px solid rgba(255,255,255,0.25);
      color:white;
      padding:16px 28px;
      border-radius:14px;
      text-decoration:none;
      backdrop-filter:blur(10px);
      transition:0.3s;
    }

    .btn-secondary-custom:hover{
      background:rgba(255,255,255,0.08);
      color:white;
    }

    /* =====================================================
       SECTION
    ===================================================== */

    .section{
      padding:90px 80px;
    }

    .section-title{
      text-align:center;
      margin-bottom:60px;
    }

    .section-title h2{
      font-size:42px;
      font-weight:800;
      color:#0F172A;
      margin-bottom:14px;
    }

    .section-title p{
      color:#64748B;
      max-width:700px;
      margin:auto;
      line-height:1.8;
    }

    /* =====================================================
       FEATURES
    ===================================================== */

    .feature-card{
      background:white;
      border-radius:24px;
      padding:35px;
      text-align:center;
      box-shadow:0 8px 30px rgba(15,23,42,0.06);
      border:1px solid #E2E8F0;
      transition:0.35s;
      height:100%;
    }

    .feature-card:hover{
      transform:translateY(-8px);
      box-shadow:0 15px 35px rgba(15,23,42,0.12);
    }

    .feature-icon{
      width:80px;
      height:80px;
      border-radius:22px;
      background:linear-gradient(135deg,#DBEAFE,#BFDBFE);
      display:flex;
      align-items:center;
      justify-content:center;
      margin:auto;
      margin-bottom:24px;
      color:#2563EB;
      font-size:30px;
    }

    .feature-card h3{
      font-size:22px;
      font-weight:700;
      margin-bottom:15px;
      color:#0F172A;
    }

    .feature-card p{
      color:#64748B;
      line-height:1.8;
      font-size:15px;
    }

    /* =====================================================
       RISK ENGINE
    ===================================================== */

    .engine-section{
      background:linear-gradient(135deg,#EFF6FF,#F8FAFC);
      border-radius:40px;
      padding:70px;
      margin:40px 60px;
    }

    .glass-card{
      background:rgba(255,255,255,0.78);
      backdrop-filter:blur(14px);
      border-radius:28px;
      padding:35px;
      border:1px solid rgba(255,255,255,0.3);
      box-shadow:0 10px 30px rgba(15,23,42,0.08);
    }

    .card-title{
      font-size:28px;
      font-weight:700;
      color:#0F172A;
      margin-bottom:28px;
    }

    .form-label{
      font-weight:600;
      color:#334155;
      margin-bottom:8px;
    }

    .form-control{
      border-radius:14px !important;
      padding:14px !important;
      border:1px solid #CBD5E1 !important;
      box-shadow:none !important;
    }

    .form-control:focus{
      border-color:#2563EB !important;
      box-shadow:0 0 0 0.18rem rgba(37,99,235,0.12) !important;
    }

    .btn-evaluate{
      width:100%;
      border:none;
      background:linear-gradient(135deg,#2563EB,#1D4ED8);
      color:white;
      padding:16px;
      border-radius:16px;
      font-weight:700;
      margin-top:16px;
      transition:0.3s;
      font-size:16px;
    }

    .btn-evaluate:hover{
      transform:translateY(-2px);
      box-shadow:0 12px 24px rgba(37,99,235,0.3);
      color:white;
    }

    /* =====================================================
       RESULT BOXES
    ===================================================== */

    .metric-card{
      background:white;
      border-radius:22px;
      padding:28px;
      margin-bottom:20px;
      border:1px solid #E2E8F0;
      box-shadow:0 5px 18px rgba(15,23,42,0.05);
    }

    .metric-label{
      color:#64748B;
      text-transform:uppercase;
      letter-spacing:1px;
      font-size:12px;
      margin-bottom:10px;
      font-weight:600;
    }

    .metric-value{
      font-size:32px;
      font-weight:800;
      color:#0F172A;
    }

    .approved{
      color:#16A34A !important;
    }

    .rejected{
      color:#DC2626 !important;
    }

    /* =====================================================
       FOOTER
    ===================================================== */

    .footer{
      margin-top:80px;
      background:#0F172A;
      color:white;
      padding:70px 80px;
      border-radius:40px 40px 0 0;
    }

    .footer h3{
      font-weight:700;
      margin-bottom:20px;
    }

    .footer p{
      color:#CBD5E1;
      line-height:1.9;
    }

    .footer-bottom{
      margin-top:40px;
      border-top:1px solid rgba(255,255,255,0.08);
      padding-top:25px;
      text-align:center;
      color:#94A3B8;
    }

    "))
  ),
  
  # =========================================================
  # NAVBAR
  # =========================================================
  
  div(class="navbar-custom d-flex justify-content-between align-items-center",
      
      div(class="d-flex align-items-center",
          
          div(class="brand-logo","SK"),
          
          div(class="brand-text",
              h2("SK FINTECH"),
              p("ADVANCED AI RISK ANALYTICS")
          )
      ),
      
      div(class="nav-links",
          a(href="#","Home"),
          a(href="#","Solutions"),
          a(href="#","Analytics"),
          a(href="#","Risk Engine"),
          a(href="#","Contact")
      )
  ),
  
  # =========================================================
  # HERO SECTION
  # =========================================================
  
  div(class="hero-section",
      
      div(class="hero-content",
          
          div(class="hero-badge",
              icon("shield-halved"),
              " AI Driven Enterprise Credit Intelligence"
          ),
          
          h1(class="hero-title",
             "Transforming ",
             span("Credit Decisions"),
             " With Artificial Intelligence"
          ),
          
          p(class="hero-subtitle",
            "SK FINTECH provides next-generation machine learning powered credit risk analytics for banks, NBFCs and fintech institutions with real-time probability scoring and automated underwriting decisions."
          ),
          
          div(class="hero-buttons",
              
              a(href="#riskengine",
                class="btn-primary-custom",
                "Launch Risk Engine"
              ),
              
              a(href="#features",
                class="btn-secondary-custom",
                "Explore Platform"
              )
          )
      )
  ),
  
  # =========================================================
  # FEATURES
  # =========================================================
  
  div(class="section", id="features",
      
      div(class="section-title",
          h2("Enterprise Risk Intelligence"),
          p("Modern AI-powered infrastructure built for financial institutions and fintech companies.")
      ),
      
      fluidRow(
        
        column(
          4,
          
          div(class="feature-card",
              
              div(class="feature-icon",
                  icon("brain")
              ),
              
              h3("Machine Learning Scoring"),
              
              p("Advanced Random Forest based predictive analytics engine trained to detect default probability with intelligent classification models.")
          )
        ),
        
        column(
          4,
          
          div(class="feature-card",
              
              div(class="feature-icon",
                  icon("chart-line")
              ),
              
              h3("Real-Time Analytics"),
              
              p("Instant credit evaluation with live risk probability calculations and automated underwriting decisions.")
          )
        ),
        
        column(
          4,
          
          div(class="feature-card",
              
              div(class="feature-icon",
                  icon("shield")
              ),
              
              h3("Operational Risk Rules"),
              
              p("Integrated business rule engine ensures secure and compliant approval decisions for every applicant.")
          )
        )
      )
  ),
  
  # =========================================================
  # RISK ENGINE
  # =========================================================
  
  div(class="engine-section", id="riskengine",
      
      div(class="section-title",
          h2("AI Credit Risk Engine"),
          p("Evaluate applicant profiles using predictive machine learning models.")
      ),
      
      fluidRow(
        
        # LEFT PANEL
        column(
          width = 5,
          
          div(class="glass-card",
              
              h3(class="card-title",
                 icon("user"),
                 " Applicant Information"
              ),
              
              numericInput(
                "age",
                "Applicant Age",
                value = 33,
                min = 18,
                max = 100
              ),
              
              numericInput(
                "income",
                "Annual Income ($)",
                value = 45000,
                min = 0
              ),
              
              numericInput(
                "experience",
                "Employment Experience (Years)",
                value = 5,
                min = 0
              ),
              
              actionButton(
                "predict_btn",
                "RUN CREDIT ANALYSIS",
                class="btn-evaluate"
              )
          )
        ),
        
        # RIGHT PANEL
        column(
          width = 7,
          
          div(class="glass-card",
              
              h3(class="card-title",
                 icon("chart-pie"),
                 " Risk Assessment Dashboard"
              ),
              
              div(class="metric-card",
                  
                  div(class="metric-label",
                      "Probability of Default"
                  ),
                  
                  uiOutput("prob_display")
              ),
              
              div(class="metric-card",
                  
                  div(class="metric-label",
                      "Risk Classification"
                  ),
                  
                  uiOutput("risk_display")
              ),
              
              div(class="metric-card",
                  
                  div(class="metric-label",
                      "Final Credit Decision"
                  ),
                  
                  uiOutput("status_display")
              )
          )
        )
      )
  ),
  
  # =========================================================
  # FOOTER
  # =========================================================
  
  div(class="footer",
      
      fluidRow(
        
        column(
          6,
          
          h3("SK FINTECH"),
          
          p("Enterprise-grade AI powered credit analytics platform designed for modern financial institutions, fintech startups and intelligent underwriting ecosystems.")
        ),
        
        column(
          3,
          
          h3("Platform"),
          
          p("Risk Analytics"),
          p("Credit Engine"),
          p("AI Underwriting"),
          p("Fraud Detection")
        ),
        
        column(
          3,
          
          h3("Technology"),
          
          p("Machine Learning"),
          p("Random Forest"),
          p("Predictive Analytics"),
          p("Real-Time Scoring")
        )
      ),
      
      div(class="footer-bottom",
          "© 2026 SK FINTECH • Advanced Risk Intelligence Platform"
      )
  )
)

# =========================================================
# SERVER
# =========================================================
server <- function(input, output, session) {
  
  observeEvent(input$predict_btn, {
    
    # Check if model exists
    if (!exists("rf_model_balanced")) {
      
      output$status_display <- renderUI({
        div(class="metric-value rejected",
            "Error: Model file not found!")
      })
      
      return()
    }
    
    # =====================================================
    # BACKEND LOGIC UNCHANGED
    # =====================================================
    
    new_data <- data.frame(
      Age = input$age,
      AMT_INCOME_TOTAL = input$income,
      Years_of_Experience = input$experience
    )
    
    prob_val <- predict(
      rf_model_balanced,
      newdata = new_data,
      type = "prob"
    )[, "1"]
    
    prob_perc <- round(prob_val * 100, 2)
    
    # Business Rules
    is_rule_reject <- (
      input$income < 30000 ||
        input$experience < 3 ||
        input$age < 18
    )
    
    # ML Threshold
    is_ml_reject <- (prob_val > 0.5)
    
    # =====================================================
    # OUTPUTS
    # =====================================================
    
    output$prob_display <- renderUI({
      
      div(class="metric-value",
          paste0(prob_perc,"%"))
    })
    
    output$risk_display <- renderUI({
      
      risk_text <- ifelse(
        is_ml_reject || is_rule_reject,
        "HIGH RISK",
        "LOW RISK"
      )
      
      risk_class <- ifelse(
        is_ml_reject || is_rule_reject,
        "metric-value rejected",
        "metric-value approved"
      )
      
      div(class=risk_class,
          risk_text)
    })
    
    output$status_display <- renderUI({
      
      if (is_rule_reject) {
        
        div(class="metric-value rejected",
            "REJECTED (Operational Rule)")
        
      } else if (is_ml_reject) {
        
        div(class="metric-value rejected",
            "REJECTED (ML Engine)")
        
      } else {
        
        div(class="metric-value approved",
            "APPROVED")
      }
    })
  })
}

# =========================================================
# RUN APPLICATION
# =========================================================
shinyApp(ui = ui, server = server)