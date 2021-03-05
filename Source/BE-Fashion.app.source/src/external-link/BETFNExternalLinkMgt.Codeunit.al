/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
codeunit 5407859 "BET FN External Link Mgt"
{
    // beterna GVO 09.11.2018 - Anlage Objekt


    trigger OnRun()
    begin
        Message(OpenPageReturnCode(Database::Item));
    end;

    [Scope('OnPrem')]
    procedure GetPath(TableID_P: Integer; Code_P: Code[20]): Text
    var
        ExternalLink_LT: Record "BET FN External Link";
        FullPath_L: Text;
        NoPathExistsErr: Label 'No path exists for code %1 and table %2.', Comment = '%1 %2';
    begin
        ExternalLink_LT.Reset();
        if not ExternalLink_LT.Get(TableID_P, Code_P) then
            Error(NoPathExistsErr, Code_P, TableID_P);
        FullPath_L := ExternalLink_LT.Path1 + ExternalLink_LT.Path2 + ExternalLink_LT.Path3;
        exit(FullPath_L);
    end;

    [Scope('OnPrem')]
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
        end else begin
            exit('');
        end;
    end;
}

