namespace BeTerna.Fashion.Foundation;

permissionset 5138654 "FN User System Right"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN User System Rights', MaxLength = 30;
    Permissions =
        system "Edit, Find" = X,
        system "Edit, Replace" = X,
        system "View, Table Filter" = X,
        system "View, FlowFilter" = X,
        system "View, Design" = X,
        system "View, Sort" = X,
        system "Attach debugger to other user's session." = X,
        system "Tools, Zoom" = X,
        system "Allow Action Export To Excel" = X,
        system "Snapshot debugging" = X,
        system "Allow Data Analysis Mode" = X;
}