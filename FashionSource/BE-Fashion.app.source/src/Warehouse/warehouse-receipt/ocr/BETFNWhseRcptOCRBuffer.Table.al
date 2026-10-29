namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Exchanges model requests and responses between the OCR session and its background request sessions:
/// one header request per attachment and one request per line batch.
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
            Caption = 'Request No.';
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
        field(9; "Request Type"; Option)
        {
            Caption = 'Request Type';
            OptionMembers = Header,"Line Batch";
            OptionCaption = 'Header,Line Batch';
        }
        field(10; "Attachment No."; Integer)
        {
            Caption = 'Attachment No.';
        }
        field(11; "Source Page"; Integer)
        {
            Caption = 'Source Page';
        }
        // Line batches over table rows cover the consecutive row IDs First..Last; 0 for header and page requests.
        field(12; "First Row ID"; Integer)
        {
            Caption = 'First Row ID';
        }
        field(13; "Last Row ID"; Integer)
        {
            Caption = 'Last Row ID';
        }
        field(14; Attempts; Integer)
        {
            Caption = 'Attempts';
        }
        // Rows still missing after the last attempt; the response is kept and the OCR session asks the user.
        field(15; Warning; Text[2048])
        {
            Caption = 'Warning';
        }
        // Reason and duration of every attempt that was retried, for diagnostics.
        field(16; "Attempt Log"; Text[2048])
        {
            Caption = 'Attempt Log';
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
