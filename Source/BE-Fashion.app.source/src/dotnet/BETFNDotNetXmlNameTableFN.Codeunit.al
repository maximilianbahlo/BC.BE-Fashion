/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407580 "BET FN DotNet XmlNameTable FN"
{
    // beterna KWE 07.05.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlNameTable: DotNet XmlNameTable;

    [Scope('OnPrem')]
    procedure GetXmlNameTable(var DotNetXmlNameTable2: DotNet XmlNameTable)
    begin
        DotNetXmlNameTable2 := DotNetXmlNameTable;
    end;

    [Scope('OnPrem')]
    procedure SetXmlNameTable(DotNetXmlNameTable2: DotNet XmlNameTable)
    begin
        DotNetXmlNameTable := DotNetXmlNameTable2;
    end;
}

