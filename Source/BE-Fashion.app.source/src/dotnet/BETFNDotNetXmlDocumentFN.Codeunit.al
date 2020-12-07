/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407577 "BET FN DotNet XmlDocument FN"
{
    // beterna KWE 07.05.19 - angelegt
    // beterna KWE 14.07.20 - NameTable() angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlDocument: DotNet XmlDocument;

    procedure InitXmlDocument()
    begin
        DotNetXmlDocument := DotNetXmlDocument.XmlDocument();
    end;

    procedure PreserveWhitespace(PreserveWhitespace: Boolean)
    begin
        DotNetXmlDocument.PreserveWhitespace := PreserveWhitespace;
    end;

    procedure Load(InStream: InStream)
    begin
        DotNetXmlDocument.Load(InStream);
    end;

    procedure OuterXml(): Text
    begin
        exit(DotNetXmlDocument.OuterXml());
    end;

    [Scope('OnPrem')]
    procedure GetXmlDocument(var DotNetXmlDocument2: DotNet XmlDocument)
    begin
        DotNetXmlDocument2 := DotNetXmlDocument;
    end;

    [Scope('OnPrem')]
    procedure SetXmlDocument(DotNetXmlDocument2: DotNet XmlDocument)
    begin
        DotNetXmlDocument := DotNetXmlDocument2;
    end;

    [Scope('OnPrem')]
    procedure SelectSingleNode(var DotNet_XmlNode: Codeunit "BET FN DotNet XmlNode FN"; var DotNet_XmlNamespaceManager: Codeunit "BET FN DotNet XmlNamespcMgr FN"; XPath: Text)
    var
        DotNetXmlNode: DotNet XmlNode;
        DotNetXmlNamespaceManager: DotNet XmlNamespaceManager;
    begin
        DotNet_XmlNamespaceManager.GetXmlNamespaceManager(DotNetXmlNamespaceManager);
        DotNetXmlNode := DotNetXmlDocument.SelectSingleNode(XPath, DotNetXmlNamespaceManager);
        DotNet_XmlNode.SetXmlNode(DotNetXmlNode);
    end;

    [Scope('OnPrem')]
    procedure IsDotNetNull(): Boolean
    begin
        exit(IsNull(DotNetXmlDocument));
    end;

    [Scope('OnPrem')]
    procedure SelectNodes(XPath: Text; var DotNet_XmlNamespaceManager: Codeunit "BET FN DotNet XmlNamespcMgr FN"; var DotNet_XmlNodeList: Codeunit "BET FN DotNet XmlNodeList FN")
    var
        DotNetXmlNamespaceManager: DotNet XmlNamespaceManager;
        DotNetXmlNodeList: DotNet XmlNodeList;
    begin
        DotNet_XmlNamespaceManager.GetXmlNamespaceManager(DotNetXmlNamespaceManager);
        DotNetXmlNodeList := DotNetXmlDocument.SelectNodes(XPath, DotNetXmlNamespaceManager);
        DotNet_XmlNodeList.SetXmlNodeList(DotNetXmlNodeList);
    end;

    [Scope('OnPrem')]
    procedure NameTable(var DotNet_XmlNameTable: Codeunit "BET FN DotNet XmlNameTable FN")
    begin
        DotNet_XmlNameTable.SetXmlNameTable(DotNetXmlDocument.NameTable);
    end;
}

