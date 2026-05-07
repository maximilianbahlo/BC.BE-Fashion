namespace BeTerna.Fashion.Foundation;

permissionset 5138655 "FN AllObj Base"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN AllObj Base', MaxLength = 30;
    Permissions =
        table * = X,
        page * = X,
        report * = X,
        codeunit * = X,
        xmlport * = X,
        query * = X;
}