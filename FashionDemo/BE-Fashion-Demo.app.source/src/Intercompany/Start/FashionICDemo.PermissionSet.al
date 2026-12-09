namespace BeTerna.Fashion.Demo.Intercompany;

permissionset 5594407 "Fashion IC Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion IC Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Intercompany Impl" = x,
        codeunit "Create IC Customer" = x,
        codeunit "Create IC Vendor" = x,
        codeunit "Create IC Location" = x,
        codeunit "Create IC Partner" = x,
        codeunit "Demo Intercompany Setup" = x,
        codeunit "Intercompany Labels" = x,
        codeunit "Link IC Partner Company" = x;
}
