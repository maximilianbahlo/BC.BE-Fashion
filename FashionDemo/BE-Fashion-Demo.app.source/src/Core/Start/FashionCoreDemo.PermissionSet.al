namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;

permissionset 5594409 "Fashion Core Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Core Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Core Impl" = X,
        codeunit "Company Setup" = X,
        codeunit "Core Labels" = X,
        codeunit "Country/Region" = X,
        codeunit "Country/Region Labels" = X,
        codeunit "Create Core No Series" = X,
        codeunit "Ensure Item Journal Batch" = X,
        codeunit "Create Order Type" = X,
        codeunit "Create Posting Setup" = X,
        codeunit "Create Return Reason" = X,
        codeunit "Create Sales Pn/Purch" = X,
        codeunit "Create Shipment Method" = X,
        codeunit "Create Shipping Agent" = X,
        codeunit "Create Shipping Cost" = X,
        codeunit "Create Shipping Unit" = X,
        codeunit "Fashion Dimension" = X,
        codeunit "No Series Labels" = X,
        codeunit "Shared Label Provider" = X,
        codeunit "Shipping Labels" = X;
}
