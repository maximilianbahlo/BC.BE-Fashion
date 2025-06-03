## Download latest Version 
``` PowerShell
gh release download --repo "BE-terna-OneBC/BC.DevTool" --archive=zip
```

## Setup 
see the [Setup-Guide](DevTool/Docu/Setup.md)

## How to Use
1. Unpack the .zip folder
2. Create your new config file based on `\.Config\_Template.ps1`.
3. Load your config file with the script `00-SetParameters.ps1`.
4. Execute all other files if needed (from 01 to 05)
    - **01:** Creates your project structure
    - **02:** Download your source code
    - **03:** Create your docker container
    - **04:** Download the artifacts manually or automatically (based on the project and parameters)
    - **05:** Publish your downloaded artifacts into your created container
5. Done: Your development environemnt is ready 

# Wiki for Workflows 
- [How to use the Multi Cherry-Pick Script](DevTool\Docu\Multi_Cherry_Pick.md)
- [How to use an externe DB](DevTool\Docu\External_Database.md)

# Workflows
- [The Multi Cherry-Pick Script](DevTool\Tasks\Source\New-MultiCherryPick.ps1)
- [Sync Translations (Xlif)](DevTool\Tasks\Source\Sync-Translation.ps1)
- [Update the BC License inside your container](DevTool\Tasks\Source\Update-License.ps1)
- [Update the Password inside your Container](DevTool\Tasks\Source\Update-PasswordInContainer.ps1)
- [Import Microsoft Apps as Source Code](DevTool\Tasks\Source\Import-MSAppsInSource.ps1)

## Consent to the Collection of Non-Personal Telemetry Data

By using this application, I hereby explicitly and irrevocably consent to the collection, storage, and processing of non-personal telemetry data. This data is collected solely for the purpose of improving and optimizing the software and its associated services.

**The following points are hereby confirmed:**

- No personal data is collected.
- The collected telemetry data is used exclusively for analysis and optimization purposes.
- The transmission of collected data to third parties will not occur unless required by law or another explicit consent is provided.
- you can see it for yourself: [here](https://portal.azure.com/#@be-terna.com/dashboard/arm/subscriptions/5566d8ce-6be9-485c-ac54-10faa0e0db1d/resourceGroups/bc-prod-telemetry-products-euw/providers/Microsoft.Portal/dashboards/711a72ce-ba02-4027-88ad-31de727fa182)

# Q&A 
- Link to Q&A is [here](https://github.com/BE-terna-OneBC/BC.DevTool/wiki/Q&A)
