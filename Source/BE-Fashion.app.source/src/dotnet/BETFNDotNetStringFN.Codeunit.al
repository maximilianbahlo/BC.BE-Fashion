/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407566 "BET FN DotNet String FN"
{
    // beterna KWE 25.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetString: DotNet String;

    procedure Set(Text: Text)
    begin
        DotNetString := Text
    end;

    procedure Replace(ToReplace: Text; ReplacementText: Text): Text
    begin
        exit(DotNetString.Replace(ToReplace, ReplacementText))
    end;

    procedure Split(DotNet_ArraySplit: Codeunit DotNet_Array; var DotNet_ArrayReturn: Codeunit DotNet_Array)
    var
        DotNetArraySplit: DotNet Array;
    begin
        DotNet_ArraySplit.GetArray(DotNetArraySplit);
        DotNet_ArrayReturn.SetArray(DotNetString.Split(DotNetArraySplit));
    end;

    procedure ToCharArray(StartIndex: Integer; Length: Integer; var DotNet_Array: Codeunit DotNet_Array)
    begin
        DotNet_Array.SetArray(DotNetString.ToCharArray(StartIndex, Length));
    end;

    procedure StartsWith(Value: Text): Boolean
    begin
        exit(DotNetString.StartsWith(Value))
    end;

    procedure EndsWith(Value: Text): Boolean
    begin
        exit(DotNetString.EndsWith(Value))
    end;

    procedure ToString(): Text
    begin
        exit(DotNetString.ToString());
    end;

    procedure IsDotNetNull(): Boolean
    begin
        exit(IsNull(DotNetString));
    end;

    procedure IsNullOrEmpty(): Boolean
    begin
        exit(DotNetString.IsNullOrEmpty(DotNetString));
    end;

    procedure IsNullOrWhiteSpace(): Boolean
    begin
        exit(DotNetString.IsNullOrWhiteSpace(DotNetString));
    end;

    procedure Contains(value: Text): Boolean
    begin
        exit(DotNetString.Contains(value));
    end;

    procedure IndexOf(Value: Text; StartIndex: Integer): Integer
    begin
        exit(DotNetString.IndexOf(Value, StartIndex));
    end;

    procedure Remove(StartIndex: Integer; "Count": Integer): Text
    begin
        exit(DotNetString.Remove(StartIndex, Count));
    end;

    procedure Length(): Integer
    begin
        exit(DotNetString.Length());
    end;

    [Scope('OnPrem')]
    procedure GetString(var DotNetString2: DotNet String)
    begin
        DotNetString2 := DotNetString
    end;

    [Scope('OnPrem')]
    procedure SetString(DotNetString2: DotNet String)
    begin
        DotNetString := DotNetString2
    end;
}

