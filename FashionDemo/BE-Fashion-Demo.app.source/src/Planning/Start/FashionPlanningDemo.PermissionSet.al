namespace BeTerna.Fashion.Demo.Planning;

permissionset 5399150 "Fashion Planning Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion Planning Demo', MaxLength = 30;

    Permissions =
        codeunit "BE-Fashion Planning Impl" = x,
        codeunit "Create NOS Dispo Data" = x,
        codeunit "Create NOS Planning History" = x,
        codeunit "Create NOS Planning Master" = x,
        codeunit "Create NOS Planning Setup" = x,
        codeunit "NOS Planning Movement" = x,
        codeunit "NOS Planning Scenario" = x;
}