namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo;
using Microsoft.Foundation.Shipping;
using Microsoft.DemoData.CRM;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Foundation.Address;
permissionset 5594452 "BET FN Fashion Core"
{
    Access = Internal;
    Assignable = false;
    Caption = 'BET FN Fashion Core';

    Permissions =
        // Codeunits
        codeunit "Company Setup" = X,
        codeunit "BE-Fashion Core Impl" = X,
        codeunit "Country/Region" = X,
        codeunit "Fashion Dimension" = X,
        codeunit "Create Order Type" = X,
        codeunit "Create Return Reason" = X,
        codeunit "Create Shipment Method" = X,
        codeunit "Create Shipping Cost" = X,
        codeunit "Create Shipping Unit" = X,
        codeunit "Shipping Labels" = X,
        codeunit "Create Sales Pn/Purch" = X,
        codeunit "No Series Labels" = X,
        codeunit "Core Labels" = X,
        codeunit "Create Posting Setup" = X,
        codeunit "Create Core No Series" = X,
        codeunit "Country/Region Labels" = X,
        codeunit "ISO Code Change" = X,

        //tables
        tabledata "Country/Region" = ri,
        tabledata "Return Reason" = ri,
        tabledata "Shipment Method" = ri,
        tabledata "BET FN Fashion Setup" = rim,
        tabledata "BET FN Order Type" = ri,
        tabledata "BET FN Shipping Cost" = rIMD;
}
