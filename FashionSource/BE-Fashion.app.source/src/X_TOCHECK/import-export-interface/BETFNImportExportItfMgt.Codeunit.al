/// <summary>
/// [import-export-interface]
/// Modules: 
/// </summary>
codeunit 5407539 "BET FN Import Export Itf Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Import Export Path" = r;

    procedure GetPathFromInterfaceCode(Code_P: Code[10]): Text
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ImportExportPath_LT: Record "BET FN Import Export Path";
    begin
        if Code_P = '' then
            exit('');

        ImportExportPath_LT.Get(Code_P);

        FashionSetup_LT.Get();
        if FashionSetup_LT."Test Database" then begin
            ImportExportPath_LT.TestField("Test Path");
            exit(ImportExportPath_LT."Test Path");
        end else begin
            ImportExportPath_LT.TestField("Productive Path");
            exit(ImportExportPath_LT."Productive Path");
        end;
    end;
}

