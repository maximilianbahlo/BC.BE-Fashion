/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407576 DotNet_XmlNode_FN
{
    // beterna KWE 07.05.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlNode: DotNet XmlNode;

    [Scope('OnPrem')]
    procedure GetXmlNode(var DotNetXmlNode2: DotNet XmlNode)
    begin
        DotNetXmlNode2 := DotNetXmlNode;
    end;

    [Scope('OnPrem')]
    procedure SetXmlNode(DotNetXmlNode2: DotNet XmlNode)
    begin
        DotNetXmlNode := DotNetXmlNode2;
    end;

    [Scope('OnPrem')]
    procedure InnerText(): Text
    begin
        exit(DotNetXmlNode.InnerText());
    end;

    [Scope('OnPrem')]
    procedure IsDotNetNull(): Boolean
    begin
        exit(IsNull(DotNetXmlNode));
    end;

    [Scope('OnPrem')]
    procedure SelectSingleNode(var DotNet_XmlNode: Codeunit DotNet_XmlNode_FN; var DotNet_XmlNamespaceManager: Codeunit DotNet_XmlNamespaceManager_FN; XPath: Text)
    var
        DotNetXmlNamespaceManager: DotNet XmlNamespaceManager;
    begin
        DotNet_XmlNamespaceManager.GetXmlNamespaceManager(DotNetXmlNamespaceManager);
        DotNetXmlNode := DotNetXmlNode.SelectSingleNode(XPath, DotNetXmlNamespaceManager);
        DotNet_XmlNode.SetXmlNode(DotNetXmlNode);
    end;

    [Scope('OnPrem')]
    procedure GetNamedItem(Attribute: Text; var DotNet_XmlAttribute: Codeunit DotNet_XmlAttribute_FN)
    var
        DotNetXmlAttribute: DotNet XmlAttribute;
    begin
        DotNetXmlAttribute := DotNetXmlNode.Attributes().GetNamedItem(Attribute);
        DotNet_XmlAttribute.SetXmlAttribute(DotNetXmlAttribute);
    end;
}

