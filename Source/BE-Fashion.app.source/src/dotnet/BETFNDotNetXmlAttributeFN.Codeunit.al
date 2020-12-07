/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407581 "BET FN DotNet XmlAttribute FN"
{
    // beterna KWE 09.05.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetXmlAttribute: DotNet XmlAttribute;

    [Scope('OnPrem')]
    procedure GetXmlAttribute(var DotNetXmlAttribute2: DotNet XmlAttribute)
    begin
        DotNetXmlAttribute2 := DotNetXmlAttribute;
    end;

    [Scope('OnPrem')]
    procedure SetXmlAttribute(DotNetXmlAttribute2: DotNet XmlAttribute)
    begin
        DotNetXmlAttribute := DotNetXmlAttribute2;
    end;

    [Scope('OnPrem')]
    procedure IsDotNetNull(): Boolean
    begin
        exit(IsNull(DotNetXmlAttribute));
    end;

    [Scope('OnPrem')]
    procedure Value(): Text
    begin
        exit(DotNetXmlAttribute.Value());
    end;
}

