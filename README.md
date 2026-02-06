# BE-terna Fashion
[![Board Status](https://dev.azure.com/BE-terna-Development/c61ba0e0-eb01-4746-ae5c-76ccb44da3d3/740dc888-ff13-4cde-89ea-58c1a10cd86a/_apis/work/boardbadge/f59972f0-3782-4ea8-b996-8f206b49273d?columnOptions=1)](https://dev.azure.com/BE-terna-Development/c61ba0e0-eb01-4746-ae5c-76ccb44da3d3/_boards/board/t/740dc888-ff13-4cde-89ea-58c1a10cd86a/Requirements/)

[![CI/CD](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/CICD.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/CICD.yaml)
[![Publish To Environment](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/PublishToEnvironment.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/PublishToEnvironment.yaml)
[![Test Next Major](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMajor.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMajor.yaml)
[![Test Next Minor](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMinor.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMinor.yaml)

## Project Overview
BE-terna Fashion providing solutions for the fashion industry using Business Central (BC). The primary language is AL.
- [EULA](https://fashion.help.be-terna.com/About/License-Agreement/)
- [Help](https://fashion.help.be-terna.com/)
- [Website](https://www.be-terna.com/industries/fashion)
- [Appsource App](https://appsource.microsoft.com/en-us/product/dynamics-365-business-central/PUBID.terna%7CAID.be-fashion%7CPAPPID.9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a?tab=Overview)
- [BC DACH Sharepoint](https://ternaprod.sharepoint.com/:u:/r/sites/BC_DACH_Business_Line/SitePages/Home.aspx?csf=1&web=1&e=vpfiO3) 

## Devops
- [Ticket Backlog](https://dev.azure.com/BE-terna-Development/BC%20DACH/_backlogs/backlog/BC%20Fashion/Epics)
- [Wiki](https://dev.azure.com/BE-terna-Development/BC%20DACH/_wiki/wikis/BC.OneBC.wiki/6518/BC-Overview)
    - [How to Contribute](https://dev.azure.com/BE-terna-Development/BC%20DACH/_wiki/wikis/BC.OneBC.wiki/7510/Workflow-Contribute-Code-to-one-product-app)
    - [Commit Message Guidelines](https://github.com/BE-terna-OneBC/BC.BE-Fashion/blob/22ba0ff35973978a767ac19f77d9c325fa475773/.github/copilot/CopilotCommitMessageInstructions.yml)
 
## Testing
- [BE-Fashion Cloud Environemnt](https://businesscentral.dynamics.com/ff76d581-3569-4f50-9fe6-81d7f3166345/Fashion-DEV)
- [QA](https://businesscentral.dynamics.com/ff76d581-3569-4f50-9fe6-81d7f3166345/Fashion-DEV-QA)

## Delivery
- Feed: https://nuget.pkg.github.com/be-terna-onebc/index.json
    - as src 
    - as version symbols

```mermaid
graph TB
    subgraph Repository["BC.BE-Fashion Repository"]
        subgraph Configuration["Configuration & CI/CD"]
            GlobalALGo[".github/AL-Go-Settings.json<br/>Global Settings"]
        end

        subgraph SourceProject["Source Project"]
            BEFashion["BE-Fashion.app.source<br/>Main Application<br/>"]
            BEFashionTests["BE-Fashion-Tests.app.source<br/>Test Suite<br/>"]
            SourceALGo[".AL-Go/settings.json<br/>Source Configuration"]
        end
        
        subgraph DemoProject["Demo Project"]
            BEFashionDemo["BE-Fashion-Demo.app.source<br/>Demo Dataset<br/>"]
            DemoALGo[".AL-Go/settings.json<br/>Demo Configuration"]
        end
        
        subgraph Deployment["Deployment Targets"]
            DevQA["Fashion-Dev-QA<br/>Continuous Deployment"]
            Dev["Fashion-Dev<br/>Manual Deployment"]
            AppSource["AppSource<br/>Marketplace Delivery"]
        end
    end
    
    %% Configuration relationships
    SourceALGo -.->|configures| BEFashion
    SourceALGo -.->|configures| BEFashionTests
    DemoALGo -.->|configures| BEFashionDemo
    GlobalALGo -.->|global settings| SourceProject
    GlobalALGo -.->|global settings| DemoProject
    
    %% Deployment flows
    BEFashion ==>|deploy| DevQA
    BEFashion ==>|deploy| Dev
    BEFashion ==>|deliver| AppSource
    BEFashionDemo ==>|deploy| DevQA
    BEFashionDemo ==>|deploy| Dev
    BEFashionDemo ==>|deliver| AppSource
    
    %% Styling
    classDef mainApp fill:#0078d4,stroke:#004578,color:#fff
    classDef testApp fill:#107c10,stroke:#0b5a0b,color:#fff
    classDef demoApp fill:#5c2d91,stroke:#3d1e60,color:#fff
    classDef config fill:#ff8c00,stroke:#cc7000,color:#fff
    classDef dependency fill:#767676,stroke:#505050,color:#fff
    classDef deployment fill:#e81123,stroke:#a50f1c,color:#fff
    
    class BEFashion mainApp
    class BEFashionTests testApp
    class BEFashionDemo demoApp
    class SourceALGo,DemoALGo,GlobalALGo,Workflows,Scripts config
    class DevQA,Dev,AppSource deployment
```
