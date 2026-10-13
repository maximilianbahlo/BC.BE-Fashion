namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Exchanges per-page model requests and responses between the OCR session and its background page sessions.
/// </summary>
table 5581079 "BET FN Whse. Rcpt. OCR Buffer"
{
    Access = Internal;
    Caption = 'Warehouse Receipt OCR Buffer';
    DataClassification = CustomerContent;
    Extensible = false;
    ReplicateData = false;

    fields
    {
        field(1; "Batch ID"; Guid)
        {
            Caption = 'Batch ID';
        }
        field(2; "Page No."; Integer)
        {
            Caption = 'Page No.';
        }
        field(3; "File Name"; Text[250])
        {
            Caption = 'File Name';
        }
        field(4; Request; Blob)
        {
            Caption = 'Request';
        }
        field(5; Response; Blob)
        {
            Caption = 'Response';
        }
        field(6; Finished; Boolean)
        {
            Caption = 'Finished';
        }
        field(7; "Error Message"; Text[2048])
        {
            Caption = 'Error Message';
        }
        field(8; Duration; Duration)
        {
            Caption = 'Duration';
        }
    }

    keys
    {
        key(PK; "Batch ID", "Page No.")
        {
            Clustered = true;
        }
    }

    internal procedure SetRequest(RequestText: Text)
    var
        OutStream: OutStream;
    begin
        Request.CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(RequestText);
    end;

    internal procedure GetRequest(): Text
    var
        InStream: InStream;
        RequestText: Text;
    begin
        CalcFields(Request);
        Request.CreateInStream(InStream, TextEncoding::UTF8);
        InStream.Read(RequestText);
        exit(RequestText);
    end;

    internal procedure SetResponse(ResponseText: Text)
    var
        OutStream: OutStream;
    begin
        Response.CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(ResponseText);
    end;

    internal procedure GetResponse(): Text
    var
        InStream: InStream;
        ResponseText: Text;
    begin
        CalcFields(Response);
        Response.CreateInStream(InStream, TextEncoding::UTF8);
        InStream.Read(ResponseText);
        exit(ResponseText);
    end;
}
