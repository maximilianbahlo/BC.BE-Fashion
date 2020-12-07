/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407578 "BET FN DotNet XmlNamespcMgr FN"
{
    // beterna KWE 07.05.19 - angelegt
    // beterna KWE 14.07.20 - AddNamespace() angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlNamespaceManager: DotNet XmlNamespaceManager;

    [Scope('OnPrem')]
    procedure GetXmlNamespaceManager(var DotNetXmlNamespaceManager2: DotNet XmlNamespaceManager)
    begin
        DotNetXmlNamespaceManager2 := DotNetXmlNamespaceManager;
    end;

    [Scope('OnPrem')]
    procedure SetXmlNamespaceManager(DotNetXmlNamespaceManager2: DotNet XmlNamespaceManager)
    begin
        DotNetXmlNamespaceManager := DotNetXmlNamespaceManager2;
    end;

    [Scope('OnPrem')]
    procedure XmlNamespaceManager(var DotNet_XmlNameTable: Codeunit "BET FN DotNet XmlNameTable FN")
    var
        DotNetXmlNameTable: DotNet XmlNameTable;
    begin
        DotNet_XmlNameTable.GetXmlNameTable(DotNetXmlNameTable);
        DotNetXmlNamespaceManager := DotNetXmlNamespaceManager.XmlNamespaceManager(DotNetXmlNameTable);
    end;

    [Scope('OnPrem')]
    procedure AddNamespace(Prefix: Text; Uri: Text)
    begin
        DotNetXmlNamespaceManager.AddNamespace(Prefix, Uri);
    end;
}

