namespace BeTerna.Fashion.Foundation;

permissionset 5138654 "FN User System Right"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN User System Rights', MaxLength = 30;
    Permissions =
system "Allow Action Export To Excel" = X,
        system "Allow Data Analysis Mode" = X,
        system "Attach debugger to other user's session." = X,
        system "Edit, Find" = X,
        system "Edit, Replace" = X,
        system "Snapshot debugging" = X,
        system "Tools, Zoom" = X,
        system "View, Design" = X,
        system "View, FlowFilter" = X,
        system "View, Sort" = X,
        system "View, Table Filter" = X;
}