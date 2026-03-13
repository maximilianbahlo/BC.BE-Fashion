namespace BeTerna.Fashion.Demo.POCs;

permissionset 5594407 "Fashion POCs Demo"
{
    Access = Internal;
    Assignable = false;
    Caption = 'Fashion POCs Demo';
    Permissions =
        codeunit "BE-Fashion POCs Impl" = X,
        codeunit "Item Distribution With AI" = X;
}