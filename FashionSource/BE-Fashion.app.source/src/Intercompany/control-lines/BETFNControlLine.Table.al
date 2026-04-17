/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
table 5232609 "BET FN Control Line"
{
    //                          Ein Öffnen der Belege hinter den Kennzahlen für andere als den aktuellen Mandant wurde aktuell nicht realisiert, da StartSession nicht mit einem gefilterten Record funktioniert!
    //                                - Funktionen "CreateURL" und "RunURL" um neue Page in anderer Session zu öffnen

    Caption = 'Control Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Control Line Co Setup" = r,
                      tabledata "BET FN Control Line" = rimd,
                      tabledata "BET FN EDI Export Handler" = r,
                      tabledata "BET FN IN DESADV Header" = r,
                      tabledata "BET FN IN INVOIC Header" = r,
                      tabledata "BET FN IN INVRPT Header" = r,
                      tabledata "BET FN IN ORDERS Header" = r,
                      tabledata "BET FN IN ORDRSP Header" = r,
                      tabledata "BET FN IN PRICAT Header" = r,
                      tabledata "BET FN IN SLSRPT Header" = r,
                      tabledata "BET FN Intercompany Setup" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Handled IC Inbox Trans." = r,
                      tabledata "IC Inbox Transaction" = r,
                      tabledata "Inventory Period" = r,
                      tabledata "Job Queue Entry" = r,
                      tabledata "Location" = r,
                      tabledata "Purch. Rcpt. Header" = r,
                      tabledata "Sales Shipment Header" = r;

    fields
    {
        field(1; Company; Text[50])
        {
            Caption = 'Company';
            TableRelation = Company;
            ToolTip = 'Specifies the Company.';
            NotBlank = true;
        }
        field(11; "IC Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IC Errors';
            ToolTip = 'Specifies No. of IC Errors.';

        }
        field(12; "IC Queue"; Integer)
        {
            BlankZero = true;
            Caption = 'IC Queue';
            ToolTip = 'Specifies No. of IC Queues.';

        }
        field(13; "IC Handled Transactions"; Integer)
        {
            BlankZero = true;
            Caption = 'IC Handled Transactions';
            ToolTip = 'Specifies No. of Handled IC Transactions.';

        }
        field(14; "IC Canceled Transactions"; Integer)
        {
            BlankZero = true;
            Caption = 'IC Canceled Transactions';
            ToolTip = 'Specifies No. of IC Canceled Transactions';

        }
        field(20; "IN PRICAT Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN PRICAT Without Error';
            ToolTip = 'Specifies the number of incoming PRICAT-documents without error.';

        }
        field(21; "IN PRICAT Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN PRICAT Error';
            ToolTip = 'Specifies the number of incoming PRICAT -documents with error.';

        }
        field(30; "IN ORDRSP Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN ORDRSP Without Error';
            ToolTip = 'Specifies the number of incoming ORDRSP-documents without error.';

        }
        field(31; "IN ORDRSP Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN ORDRSP Error';
            ToolTip = 'Specifies the number of incoming ORDRSP -documents with error.';

        }
        field(40; "IN DESADV Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN DESADV Without Error';
            ToolTip = 'Specifies the number of incoming DESADV-documents without error.';

        }
        field(41; "IN DESADV Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN DESADV Error';
            ToolTip = 'Specifies the number of incoming DESADV-documents with error.';

        }
        field(50; "IN SLSRPT Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN SLSRPT Without Error';
            ToolTip = 'Specifies the number of incoming SLSRPT-documents with error.';

        }
        field(51; "IN SLSRPT Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN SLSRPT Error';
            ToolTip = 'Specifies the number of incoming SLSRPT-documents with error.';

        }
        field(60; "IN INVRPT Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN INVRPT Without Error';
            ToolTip = 'Specifies the number of incoming INVRPT-documents with error.';

        }
        field(61; "IN INVRPT Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN INVRPT Error';
            ToolTip = 'Specifies the number of incoming INVRPT-documents with error.';

        }
        field(70; "IN INVOIC Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN INVOIC Without Error';
            ToolTip = 'Specifies the number of incoming INVOIC-documents without error.';

        }
        field(71; "IN INVOIC Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN INVOIC Error';
            ToolTip = 'Specifies the number of incoming INVOIC-documents with error.';

        }
        field(80; "OUT ORDERS To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDERS To Create';
            ToolTip = 'Specifies the number of outgoing ORDER-documents To Create.';

        }
        field(81; "OUT ORDERS To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDERS To Export';
            ToolTip = 'Specifies the number of outgoing ORDER-documents To Export.';

        }
        field(82; "OUT ORDERS To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDERS To Create Error';
            ToolTip = 'Specifies the number of outgoing ORDER-documents To Create with error.';

        }
        field(83; "OUT ORDERS To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDERS To Export Error';
            ToolTip = 'Specifies the number of outgoing ORDER-documents To Export with error.';

        }
        field(90; "IN ORDERS Without Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN ORDERS Without Error';
            ToolTip = 'Specifies the value of the IN ORDERS Without Error field.', Comment = '%';

        }
        field(91; "IN ORDERS Error"; Integer)
        {
            BlankZero = true;
            Caption = 'IN ORDERS Error';
            ToolTip = 'Specifies the value of the IN ORDERS Error field.', Comment = '%';

        }
        field(100; "JobQueue Ready"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue Ready';
            ToolTip = 'Specifies the number of ready Job Queues.';

        }
        field(101; "JobQueue In Process"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue In Process';
            ToolTip = 'Specifies the number of Job Queues In Process.';

        }
        field(102; "JobQueue Error"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue Error';
            ToolTip = 'Specifies No. of Job Queues with error.';

        }
        field(103; "JobQueue On Hold"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue On Hold';
            ToolTip = 'Specifies the number of Job Queues on fold.';

        }
        field(104; "JobQueue Finished"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue Finished';
            ToolTip = 'Specifies the number of Job Queues finished.';
        }
        field(105; "JobQueue Total"; Integer)
        {
            BlankZero = true;
            Caption = 'JobQueue Total';
            ToolTip = 'Specifies the number of total Job Queues.';

        }
        field(110; "OUT PRICAT To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT PRICAT To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(111; "OUT PRICAT To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT PRICAT To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(112; "OUT PRICAT To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT PRICAT To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(113; "OUT PRICAT To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT PRICAT To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(120; "OUT ORDRSP To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDRSP To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(121; "OUT ORDRSP To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDRSP To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(122; "OUT ORDRSP To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDRSP To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(123; "OUT ORDRSP To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT ORDRSP To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(130; "OUT DESADV To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT DESADV To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(131; "OUT DESADV To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT DESADV To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(132; "OUT DESADV To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT DESADV To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(133; "OUT DESADV To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT DESADV To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(140; "OUT INVOIC To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVOIC To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(141; "OUT INVOIC To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVOIC To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(142; "OUT INVOIC To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVOIC To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(143; "OUT INVOIC To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVOIC To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(150; "OUT INVRPT To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVRPT To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(151; "OUT INVRPT To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVRPT To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(152; "OUT INVRPT To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVRPT To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(153; "OUT INVRPT To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT INVRPT To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(160; "OUT SLSRPT To Create"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT SLSRPT To Create';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(161; "OUT SLSRPT To Export"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT SLSRPT To Export';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", false);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(162; "OUT SLSRPT To Create Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT SLSRPT To Create Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Create);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(163; "OUT SLSRPT To Export Error"; Integer)
        {
            BlankZero = true;
            Caption = 'OUT SLSRPT To Export Error';

            trigger OnLookup()
            begin
                this.EDIExportHandler_GT.Reset();
                this.EDIExportHandler_GT.SetRange("Has Error", true);
                this.EDIExportHandler_GT.SetRange(Status, this.EDIExportHandler_GT.Status::Export);
                this.EDIExportHandler_GT.SetRange("EDI Document Type", this.EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(this.RecordRef_GTR);
                this.RecordRef_GTR.GetTable(this.EDIExportHandler_GT);
                this.BETFNControlLinesMgt.CreateURL(Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", this.RecordRef_GTR);
            end;
        }
        field(202; "S. Shpt. Shipped Not Invoiced"; Integer)
        {
            BlankZero = true;
            Caption = 'Sales Shipment - Shipped Not Invoiced';
            ToolTip = 'Specifies the Sales Shipments that are shipped and not invoiced.';

        }
        field(203; "P. Rcpt. Received Not Invoiced"; Integer)
        {
            BlankZero = true;
            Caption = 'Purchase Receipt - Received Not Invoiced';
            ToolTip = 'Specifies the Purchase Receipts that are received and not invoiced.';

        }
        field(400; "Allow Posting From"; Date)
        {
            Caption = 'Allow Posting From';
            ToolTip = 'Specifies the Allow Posting From Date.';

        }
        field(401; "Allow Posting To"; Date)
        {
            Caption = 'Allow Posting To';
            ToolTip = 'Specifies the Allow Posting To Date.';

        }
        field(402; "Last Open Inv. Period Name"; Text[50])
        {
            Caption = 'Last Open Inv. Period Name';
            ToolTip = 'Specifies the Last Open Inv. Period Name.';

        }
        field(403; "Last Open Inv. Period End Date"; Date)
        {
            Caption = 'Last Open Inv. Period Ending Date';
            ToolTip = 'Specifies the Last Open Inv. Period End Date.';

        }
    }

    keys
    {
        key(Key1; Company)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        EDIExportHandler_GT: Record "BET FN EDI Export Handler";
        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
        RecordRef_GTR: RecordRef;

    procedure CreateICControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        ICSetup_LT: Record "BET FN Intercompany Setup";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        this.DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange("Show in IC Control Center", true);
        if ControlLineCompanySetup_LT.Find('-') then
            repeat
                ICSetup_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                if ICSetup_LT.Get() then begin
                    this.InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");

                    ICInboxTransaction_LT.Reset();
                    ICInboxTransaction_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                    ICInboxTransaction_LT.SetRange("BET FN Has Error", true);
                    ICInboxTransaction_LT.SetFilter("Line Action", '<>%1', ICInboxTransaction_LT."Line Action"::Cancel);
                    ControlLine_PT."IC Error" := ICInboxTransaction_LT.Count();

                    ICInboxTransaction_LT.Reset();
                    ICInboxTransaction_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                    ICInboxTransaction_LT.SetRange("BET FN Has Error", false);
                    ControlLine_PT."IC Queue" := ICInboxTransaction_LT.Count();

                    HandledICInboxTrans_LT.Reset();
                    HandledICInboxTrans_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                    ControlLine_PT."IC Handled Transactions" := HandledICInboxTrans_LT.Count();

                    ICInboxTransaction_LT.Reset();
                    ICInboxTransaction_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                    ICInboxTransaction_LT.SetRange("Line Action", ICInboxTransaction_LT."Line Action"::Cancel);
                    ControlLine_PT."IC Canceled Transactions" := ICInboxTransaction_LT.Count();

                    ControlLine_PT.Modify();
                end;
            until ControlLineCompanySetup_LT.Next() = 0;

    end;

    procedure CreateJobQueueControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        JobQueueEntry: Record "Job Queue Entry";
    begin
        this.DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange("Show in Job Que Contol Center", true);
        if ControlLineCompanySetup_LT.Find('-') then
            repeat
                this.InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
                //Ready
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Ready);
                ControlLine_PT."JobQueue Ready" := JobQueueEntry.Count();
                //In Process
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                JobQueueEntry.SetRange(Status, JobQueueEntry.Status::"In Process");
                ControlLine_PT."JobQueue In Process" := JobQueueEntry.Count();
                //Error
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Error);
                ControlLine_PT."JobQueue Error" := JobQueueEntry.Count();
                //On Hold
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                JobQueueEntry.SetRange(Status, JobQueueEntry.Status::"On Hold");
                ControlLine_PT."JobQueue On Hold" := JobQueueEntry.Count();
                //Finished
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Finished);
                ControlLine_PT."JobQueue Finished" := JobQueueEntry.Count();
                //Total
                JobQueueEntry.Reset();
                JobQueueEntry.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                ControlLine_PT."JobQueue Total" := JobQueueEntry.Count();

                ControlLine_PT.Modify();
            until ControlLineCompanySetup_LT.Next() = 0;

    end;

    procedure CreateEDIControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
    begin
        this.DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in EDI Control Center", true);
        if ControlLineCompanySetup_LT.Find('-') then
            repeat
                this.InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
                // IN PRICAT
                // Ohne Fehler
                INPRICATHeader_LT.Reset();
                INPRICATHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INPRICATHeader_LT.SetRange("Has Error", false);
                ControlLine_PT."IN PRICAT Without Error" := INPRICATHeader_LT.Count();
                // mit Fehler
                INPRICATHeader_LT.Reset();
                INPRICATHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INPRICATHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN PRICAT Error" := INPRICATHeader_LT.Count();
                // IN ORDRSP
                // Ohne Fehler
                INORDRSPHeader_LT.Reset();
                INORDRSPHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INORDRSPHeader_LT.SetRange("Has Error", false);
                ControlLine_PT."IN ORDRSP Without Error" := INORDRSPHeader_LT.Count();
                // mit Fehler
                INORDRSPHeader_LT.Reset();
                INORDRSPHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INORDRSPHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN ORDRSP Error" := INORDRSPHeader_LT.Count();
                // IN DESDAV
                // Ohne Fehler
                INDESADVHeader_LT.Reset();
                INDESADVHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INDESADVHeader_LT.SetRange("Has Error", false);
                INDESADVHeader_LT.SetRange("Document created", false);
                ControlLine_PT."IN DESADV Without Error" := INDESADVHeader_LT.Count();
                // mit Fehler
                INDESADVHeader_LT.Reset();
                INDESADVHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INDESADVHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN DESADV Error" := INDESADVHeader_LT.Count();
                // IN SLSRPT
                // Ohne Fehler
                INSLSRPTHeader_LT.Reset();
                INSLSRPTHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INSLSRPTHeader_LT.SetRange("Has Error", false);
                ControlLine_PT."IN SLSRPT Without Error" := INSLSRPTHeader_LT.Count();
                // mit Fehler
                INSLSRPTHeader_LT.Reset();
                INSLSRPTHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                INSLSRPTHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN SLSRPT Error" := INSLSRPTHeader_LT.Count();
                // IN INVRPT
                // Ohne Fehler
                ININVRPTHeader_LT.Reset();
                ININVRPTHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                ININVRPTHeader_LT.SetRange("Has Error", false);
                ControlLine_PT."IN INVRPT Without Error" := ININVRPTHeader_LT.Count();
                // mit Fehler
                ININVRPTHeader_LT.Reset();
                ININVRPTHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                ININVRPTHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN INVRPT Error" := ININVRPTHeader_LT.Count();
                // IN INVOIC
                // Ohne Fehler
                ININVOICHeader_LT.Reset();
                ININVOICHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                ININVOICHeader_LT.SetRange("Has Error", false);
                ControlLine_PT."IN INVOIC Without Error" := ININVOICHeader_LT.Count();
                // mit Fehler
                ININVOICHeader_LT.Reset();
                ININVOICHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                ININVOICHeader_LT.SetRange("Has Error", true);
                ControlLine_PT."IN INVOIC Error" := ININVOICHeader_LT.Count();
                // OUT ORDERS
                // zu erstellen
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS");
                ControlLine_PT."OUT ORDERS To Create" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS");
                ControlLine_PT."OUT ORDERS To Create Error" := EDIExportHandler_LT.Count();
                // zu exportieren
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS");
                ControlLine_PT."OUT ORDERS To Export" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS");
                ControlLine_PT."OUT ORDERS To Export Error" := EDIExportHandler_LT.Count();
                // OUT INVRPT
                // zu erstellen
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT");
                ControlLine_PT."OUT INVRPT To Create" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT");
                ControlLine_PT."OUT INVRPT To Create Error" := EDIExportHandler_LT.Count();
                // zu exportieren
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT");
                ControlLine_PT."OUT INVRPT To Export" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT");
                ControlLine_PT."OUT INVRPT To Export Error" := EDIExportHandler_LT.Count();
                // OUT SLSRPT
                // zu erstellen
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT");
                ControlLine_PT."OUT SLSRPT To Create" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT");
                ControlLine_PT."OUT SLSRPT To Create Error" := EDIExportHandler_LT.Count();
                // zu exportieren
                // ohne Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", false);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT");
                ControlLine_PT."OUT SLSRPT To Export" := EDIExportHandler_LT.Count();
                // mit Fehler
                EDIExportHandler_LT.Reset();
                EDIExportHandler_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                EDIExportHandler_LT.SetRange("Has Error", true);
                EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Export);
                EDIExportHandler_LT.SetRange("EDI Document Type", EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT");
                ControlLine_PT."OUT SLSRPT To Export Error" := EDIExportHandler_LT.Count();
                ControlLine_PT.Modify();
            until ControlLineCompanySetup_LT.Next() = 0;

    end;

    procedure CreateWWSControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        UpdateListMsg: Label 'Update List: ';
        LocationFilter_L: Text;
    begin
        LocationFilter_L := '';
        LocationFilter_L := ControlLine_PT.CalcTransitLocationFilter();

        this.DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in WWS Control Center", true);
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ControlLineCompanySetup_LT.Count(), UpdateListMsg);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                DialogMgt_LC.UpdateDialog(0);

                this.InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
                // VK-Lieferungen nicht fakturiert....
                SalesShipmentHeader_LT.Reset();
                SalesShipmentHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                SalesShipmentHeader_LT.SetCurrentKey("BET FN Shipped Not Invoiced");
                SalesShipmentHeader_LT.SetRange("BET FN Shipped Not Invoiced", true);
                ControlLine_PT."S. Shpt. Shipped Not Invoiced" := SalesShipmentHeader_LT.Count();
                // EK-Lieferungen nicht fakturiert....
                PurchRcptHeader_LT.Reset();
                PurchRcptHeader_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                PurchRcptHeader_LT.SetCurrentKey("BET FN Received Not Invoiced");
                PurchRcptHeader_LT.SetRange("BET FN Received Not Invoiced", true);
                ControlLine_PT."P. Rcpt. Received Not Invoiced" := PurchRcptHeader_LT.Count();

                ControlLine_PT.Modify();
            until ControlLineCompanySetup_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

    end;

    procedure CreateFICOControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        InventoryPeriod_LT: Record "Inventory Period";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        UpdateListMsg: Label 'Update List: ';
        LocationFilter_L: Text;
    begin
        LocationFilter_L := '';
        LocationFilter_L := ControlLine_PT.CalcTransitLocationFilter();

        this.DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in FICO Control Center", true);
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ControlLineCompanySetup_LT.Count(), UpdateListMsg);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                DialogMgt_LC.UpdateDialog(0);

                this.InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
                // Felder füllen....
                GeneralLedgerSetup_LT.Reset();
                GeneralLedgerSetup_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                if GeneralLedgerSetup_LT.FindFirst() then begin
                    ControlLine_PT."Allow Posting From" := GeneralLedgerSetup_LT."Allow Posting From";
                    ControlLine_PT."Allow Posting To" := GeneralLedgerSetup_LT."Allow Posting To";
                end;

                InventoryPeriod_LT.Reset();
                InventoryPeriod_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                InventoryPeriod_LT.SetCurrentKey("Ending Date");
                InventoryPeriod_LT.SetRange(Closed, false);
                if InventoryPeriod_LT.FindFirst() then begin
                    ControlLine_PT."Last Open Inv. Period Name" := InventoryPeriod_LT.Name;
                    ControlLine_PT."Last Open Inv. Period End Date" := InventoryPeriod_LT."Ending Date";
                end;

                ControlLine_PT.Modify();
            until ControlLineCompanySetup_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure InitLine(var ControlLine_PT: Record "BET FN Control Line"; CompanyName_P: Text[50])
    begin
        ControlLine_PT.Init();
        ControlLine_PT.Company := CompanyName_P;
        ControlLine_PT.Insert();

    end;

    local procedure DeleteLinesBefore(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    begin
        if InitLines_P and this.IsTemporary() then begin
            ControlLine_PT.Reset();
            ControlLine_PT.DeleteAll();
        end;
    end;

    procedure CalcTransitLocationFilter() Return_RP: Text
    var
        Location_LT: Record Location;
    begin
        Return_RP := '';

        Location_LT.Reset();
        Location_LT.SetRange("Use As In-Transit", true);
        if Location_LT.FindSet() then
            repeat
                if Return_RP <> '' then
                    Return_RP := Return_RP + '|' + Location_LT.Code
                else
                    Return_RP := Location_LT.Code;
            until Location_LT.Next() = 0;

        exit(Return_RP);
    end;

    [Obsolete('#39887 Pending removal - please use "BET FN ControlLines Mgt".CreateUrl instead(will be removed in Version 29)', '26.5')]
    procedure CreateURL(ClientType_P: Option Current,Default,Windows,Web,SOAP,ODATA; Company_P: Text; ObjectType_P: Option "Table","Page","Report","Codeunit","Query","XMLport"; ObjectID_P: Integer; RecordID_P: Integer; var RecRef_PTR: RecordRef)
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        InventoryPeriod_LT: Record "Inventory Period";
        JobQueueEntry_LT: Record "Job Queue Entry";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        URL_L: Text;
    begin
        if ObjectType_P <> ObjectType_P::Page then
            Error('');

        if ClientType_P <> ClientType_P::Windows then
            Error('');

        case RecordID_P of
            Database::"Job Queue Entry":
                begin
                    JobQueueEntry_LT.Reset();
                    RecRef_PTR.SetTable(JobQueueEntry_LT);
                    if Company_P <> CompanyName() then begin
                        JobQueueEntry_LT.ChangeCompany(Company_P);
                        if JobQueueEntry_LT.FindFirst() then
                            URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, JobQueueEntry_LT)
                        else
                            URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
#pragma warning disable AL0432
                        this.RunURL(URL_L);
#pragma warning restore AL0432
                    end
                    else
                        Page.Run(ObjectID_P, JobQueueEntry_LT);
                end;

            Database::"BET FN IN PRICAT Header":
                begin
                    INPRICATHeader_LT.Reset();
                    RecRef_PTR.SetTable(INPRICATHeader_LT);
                    if Company_P <> CompanyName() then
                        INPRICATHeader_LT.ChangeCompany(Company_P);
                    if INPRICATHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, INPRICATHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, INPRICATHeader_LT);
                end;

            Database::"BET FN IN ORDRSP Header":
                begin
                    INORDRSPHeader_LT.Reset();
                    RecRef_PTR.SetTable(INORDRSPHeader_LT);
                    if Company_P <> CompanyName() then
                        INORDRSPHeader_LT.ChangeCompany(Company_P);
                    if INORDRSPHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, INORDRSPHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, INORDRSPHeader_LT);
                end;

            Database::"BET FN IN DESADV Header":
                begin
                    INDESADVHeader_LT.Reset();
                    RecRef_PTR.SetTable(INDESADVHeader_LT);
                    if Company_P <> CompanyName() then
                        INDESADVHeader_LT.ChangeCompany(Company_P);
                    if INDESADVHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, INDESADVHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, INDESADVHeader_LT);
                end;

            Database::"BET FN IN INVOIC Header":
                begin
                    ININVOICHeader_LT.Reset();
                    RecRef_PTR.SetTable(ININVOICHeader_LT);
                    if Company_P <> CompanyName() then
                        ININVOICHeader_LT.ChangeCompany(Company_P);
                    if ININVOICHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, ININVOICHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, ININVOICHeader_LT);
                end;

            Database::"BET FN IN SLSRPT Header":
                begin
                    INSLSRPTHeader_LT.Reset();
                    RecRef_PTR.SetTable(INSLSRPTHeader_LT);
                    if Company_P <> CompanyName() then
                        INSLSRPTHeader_LT.ChangeCompany(Company_P);
                    if INSLSRPTHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, INSLSRPTHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, INSLSRPTHeader_LT);
                end;

            Database::"BET FN IN INVRPT Header":
                begin
                    ININVRPTHeader_LT.Reset();
                    RecRef_PTR.SetTable(ININVRPTHeader_LT);
                    if Company_P <> CompanyName() then
                        ININVRPTHeader_LT.ChangeCompany(Company_P);
                    if ININVRPTHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, ININVRPTHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, ININVRPTHeader_LT);
                end;

            Database::"BET FN EDI Export Handler":
                begin
                    EDIExportHandler_LT.Reset();
                    RecRef_PTR.SetTable(EDIExportHandler_LT);
                    if Company_P <> CompanyName() then
                        EDIExportHandler_LT.ChangeCompany(Company_P);
                    if EDIExportHandler_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, EDIExportHandler_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, EDIExportHandler_LT);
                end;

            Database::"IC Inbox Transaction":
                begin
                    ICInboxTransaction_LT.Reset();
                    RecRef_PTR.SetTable(ICInboxTransaction_LT);
                    if Company_P <> CompanyName() then
                        ICInboxTransaction_LT.ChangeCompany(Company_P);
                    if ICInboxTransaction_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, ICInboxTransaction_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, ICInboxTransaction_LT);
                end;

            Database::"Handled IC Inbox Trans.":
                begin
                    HandledICInboxTrans_LT.Reset();
                    RecRef_PTR.SetTable(HandledICInboxTrans_LT);
                    if Company_P <> CompanyName() then
                        HandledICInboxTrans_LT.ChangeCompany(Company_P);
                    if HandledICInboxTrans_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, HandledICInboxTrans_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, HandledICInboxTrans_LT);
                end;

            Database::"Sales Shipment Header":
                begin
                    SalesShipmentHeader_LT.Reset();
                    RecRef_PTR.SetTable(SalesShipmentHeader_LT);
                    if Company_P <> CompanyName() then
                        SalesShipmentHeader_LT.ChangeCompany(Company_P);
                    if SalesShipmentHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, SalesShipmentHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, SalesShipmentHeader_LT);
                end;

            Database::"Purch. Rcpt. Header":
                begin
                    PurchRcptHeader_LT.Reset();
                    RecRef_PTR.SetTable(PurchRcptHeader_LT);
                    if Company_P <> CompanyName() then
                        PurchRcptHeader_LT.ChangeCompany(Company_P);
                    if PurchRcptHeader_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, PurchRcptHeader_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, PurchRcptHeader_LT);
                end;

            Database::"General Ledger Setup":
                begin
                    GeneralLedgerSetup_LT.Reset();
                    RecRef_PTR.SetTable(GeneralLedgerSetup_LT);
                    if Company_P <> CompanyName() then
                        GeneralLedgerSetup_LT.ChangeCompany(Company_P);
                    if GeneralLedgerSetup_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, GeneralLedgerSetup_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AL0432
#pragma warning disable AA0248
                    RunURL(URL_L)
#pragma warning restore AA0248
#pragma warning restore AL0432
                    else
                        Page.Run(ObjectID_P, GeneralLedgerSetup_LT);
                end;

            Database::"Inventory Period":
                begin
                    InventoryPeriod_LT.Reset();
                    RecRef_PTR.SetTable(InventoryPeriod_LT);
                    if Company_P <> CompanyName() then
                        InventoryPeriod_LT.ChangeCompany(Company_P);
                    if InventoryPeriod_LT.FindFirst() then
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P, InventoryPeriod_LT)
                    else
                        URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
#pragma warning disable AA0248
#pragma warning disable AL0432
                    RunURL(URL_L)
#pragma warning restore AL0432
#pragma warning restore AA0248
                    else
                        Page.Run(ObjectID_P, InventoryPeriod_LT);
                end;

            else begin
                URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                if Company_P <> CompanyName() then
#pragma warning disable AA0248
#pragma warning disable AL0432
                    RunURL(URL_L)
#pragma warning restore AL0432
#pragma warning restore AA0248
                else
                    Page.Run(ObjectID_P);
            end;
        end;
    end;

    [Obsolete('#39887 Pending removal - please use "BET FN ControlLines Mgt".RunUrl instead(will be removed in Version 29)', '26.5')]
    procedure RunURL(URL_P: Text)
    begin
        if URL_P <> '' then
            Hyperlink(URL_P);
    end;

}

