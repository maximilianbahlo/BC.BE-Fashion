/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
codeunit 5407859 "BET FN External Link Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49903 Pending removal - has no references to other processes within Fashion (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    Access = Public;
    Permissions = tabledata "BET FN External Link" = r;


    trigger OnRun()
    begin
        Message(OpenPageReturnCode(Database::Item));
    end;

    procedure GetPath(TableID_P: Integer; Code_P: Code[20]): Text
    var
        ExternalLink_LT: Record "BET FN External Link";
        NoPathExistsErr: Label 'No path exists for code %1 and table %2.', Comment = '%1 %2';
        FullPath_L: Text;
    begin
        ExternalLink_LT.Reset();
        if not ExternalLink_LT.Get(TableID_P, Code_P) then
            Error(NoPathExistsErr, Code_P, TableID_P);
        FullPath_L := ExternalLink_LT.Path1 + ExternalLink_LT.Path2 + ExternalLink_LT.Path3;
        exit(FullPath_L);
    end;

    procedure OpenPageReturnCode(SourceTableID_P: Integer): Code[20]
    var
        ExternalLink_LT: Record "BET FN External Link";
        ExternalLinks_LP: Page "BET FN External Links";
    begin
        ExternalLink_LT.Reset();
        ExternalLink_LT.FilterGroup(2);
        ExternalLink_LT.SetRange("Table ID", SourceTableID_P);
        ExternalLink_LT.FilterGroup(0);
        ExternalLinks_LP.LookupMode(true);
        ExternalLinks_LP.SetTableView(ExternalLink_LT);
        if ExternalLinks_LP.RunModal() = Action::LookupOK then begin
            ExternalLinks_LP.GetRecord(ExternalLink_LT);
            exit(ExternalLink_LT.Code);
        end else
            exit('');
    end;
}

