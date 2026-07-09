namespace BeTerna.Fashion.NoSeriesManagement.Test;

permissionset 50000 "NoSeriesAdmin Tests"
{
    Access = Internal;
    Assignable = false;
    Permissions =
        codeunit "NoSeriesAdminAssert" = X,
        codeunit "NoSeriesAdminCreateNoSerITest" = X,
        codeunit "NoSeriesAdminFactory" = X,
        codeunit "NoSeriesAdminManagementUTest" = X;
}
