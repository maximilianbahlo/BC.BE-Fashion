/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407579 "BET FN DotNet XmlNodeList FN"
{
    // beterna KWE 07.05.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlNodeList: DotNet XmlNodeList;

    [Scope('OnPrem')]
    procedure GetXmlNodeList(var DotNetXmlNodeList2: DotNet XmlNodeList)
    begin
        DotNetXmlNodeList2 := DotNetXmlNodeList;
    end;

    [Scope('OnPrem')]
    procedure SetXmlNodeList(DotNetXmlNodeList2: DotNet XmlNodeList)
    begin
        DotNetXmlNodeList := DotNetXmlNodeList2;
    end;

    [Scope('OnPrem')]
    procedure IsDotNetNull(): Boolean
    begin
        exit(IsNull(DotNetXmlNodeList));
    end;

    [Scope('OnPrem')]
    procedure "Count"(): Integer
    begin
        exit(DotNetXmlNodeList.Count());
    end;

    [Scope('OnPrem')]
    procedure Item(Index: Integer; var DotNet_XmlNode: Codeunit "BET FN DotNet XmlNode FN")
    var
        DotNetXmlNode: DotNet XmlNode;
    begin
        DotNetXmlNode := DotNetXmlNodeList.Item(Index);
        DotNet_XmlNode.GetXmlNode(DotNetXmlNode);
    end;
}

