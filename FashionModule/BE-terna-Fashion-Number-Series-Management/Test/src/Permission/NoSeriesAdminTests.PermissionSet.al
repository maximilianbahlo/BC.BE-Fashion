namespace BeTerna.Fashion.NoSeriesManagement.Test;

permissionset 91010 "NoSeriesAdmin Tests"
{
    Access = Internal;
    Assignable = false;
    Permissions =
        codeunit "NoSeriesAdminAssert" = X,
        codeunit "NoSeriesAdminCreateNoSerITest" = X,
        codeunit "NoSeriesAdminFactory" = X,
        codeunit "NoSeriesAdminManagementUTest" = X;
}
