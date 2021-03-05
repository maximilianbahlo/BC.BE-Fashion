/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
table 5232609 "BET FN Control Line"
{
    // #347 BEDAV FL 01.12.16 - Objekt NEU
    //                          Ein Öffnen der Belege hinter den Kennzahlen für andere als den aktuellen Mandant wurde aktuell nicht realisiert, da StartSession nicht mit einem gefilterten Record funktioniert!
    // BEDAV YB 22.02.2017 Ticket 874 - Mehrmandantenfähigkeit für alle Kontrollzeilen
    //                                - Funktionen "CreateURL" und "RunURL" um neue Page in anderer Session zu öffnen
    // beterna FL 20.03.17 Kontrollzeilen für FICO #807
    // beterna USC 05.07.17 Fktn. "CreateURL", "RunURL" aus CU Master Data Mgt. in diese Tabelle übernommen, entsprechende Aufrufe korrigiert (#953)

    Caption = 'Control Line';

    fields
    {
        field(1; Company; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Company';
            TableRelation = Company;
        }
        field(11; "IC Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IC Errors';
            Description = 'IC';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ICInboxTransaction_GT.Reset();
                ICInboxTransaction_GT.SetRange("BET FN Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ICInboxTransaction_GT);
                CreateURL(2, Company, 1, Page::"IC Inbox Transactions", Database::"IC Inbox Transaction", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(12; "IC Queue"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IC Queue';
            Description = 'IC';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ICInboxTransaction_GT.Reset();
                ICInboxTransaction_GT.SetRange("BET FN Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ICInboxTransaction_GT);
                CreateURL(2, Company, 1, Page::"IC Inbox Transactions", Database::"IC Inbox Transaction", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(13; "IC Handled Transactions"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IC Handled Transactions';
            Description = 'IC';

            trigger OnLookup()
            var
                HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
            begin
                // BEDAV YB 22.02.2017 ...
                HandledICInboxTrans_LT.Reset();
                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(HandledICInboxTrans_LT);
                CreateURL(2, Company, 1, Page::"Handled IC Inbox Transactions", Database::"Handled IC Inbox Trans.", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(14; "IC Canceled Transactions"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IC Canceled Transactions';
            Description = 'IC';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ICInboxTransaction_GT.Reset();
                ICInboxTransaction_GT.SetRange("Line Action", ICInboxTransaction_GT."Line Action"::Cancel);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ICInboxTransaction_GT);
                CreateURL(2, Company, 1, Page::"IC Inbox Transactions", Database::"IC Inbox Transaction", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(20; "IN PRICAT Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN PRICAT Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INPRICATHeader_GT.Reset();
                INPRICATHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INPRICATHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN PRICAT List", Database::"BET FN IN PRICAT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(21; "IN PRICAT Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN PRICAT Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INPRICATHeader_GT.Reset();
                INPRICATHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INPRICATHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN PRICAT List", Database::"BET FN IN PRICAT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(30; "IN ORDRSP Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN ORDRSP Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INORDRSPHeader_GT.Reset();
                INORDRSPHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INORDRSPHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN ORDRSP List", Database::"BET FN IN ORDRSP Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(31; "IN ORDRSP Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN ORDRSP Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INORDRSPHeader_GT.Reset();
                INORDRSPHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INORDRSPHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN ORDRSP List", Database::"BET FN IN ORDRSP Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(40; "IN DESADV Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN DESADV Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INDESADVHeader_GT.Reset();
                INDESADVHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INDESADVHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN DESADV List", Database::"BET FN IN DESADV Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(41; "IN DESADV Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN DESADV Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INDESADVHeader_GT.Reset();
                INDESADVHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INDESADVHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN DESADV List", Database::"BET FN IN DESADV Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(50; "IN SLSRPT Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN SLSRPT Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INSLSRPTHeader_GT.Reset();
                INSLSRPTHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INSLSRPTHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN SLSRPT List", Database::"BET FN IN SLSRPT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(51; "IN SLSRPT Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN SLSRPT Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                INSLSRPTHeader_GT.Reset();
                INSLSRPTHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INSLSRPTHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN SLSRPT List", Database::"BET FN IN SLSRPT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(60; "IN INVRPT Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVRPT Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ININVRPTHeader_GT.Reset();
                ININVRPTHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ININVRPTHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN INVRPT List", Database::"BET FN IN INVRPT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(61; "IN INVRPT Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVRPT Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ININVRPTHeader_GT.Reset();
                ININVRPTHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ININVRPTHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN INVRPT List", Database::"BET FN IN INVRPT Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(70; "IN INVOIC Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOIC Without Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ININVOICHeader_GT.Reset();
                ININVOICHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ININVOICHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN INVOIC List", Database::"BET FN IN INVOIC Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(71; "IN INVOIC Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN INVOIC Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                ININVOICHeader_GT.Reset();
                ININVOICHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(ININVOICHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN INVOIC List", Database::"BET FN IN INVOIC Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(80; "OUT ORDERS To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDERS To Create';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDERS");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(81; "OUT ORDERS To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDERS To Export';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDERS");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(82; "OUT ORDERS To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDERS To Create Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDERS");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(83; "OUT ORDERS To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDERS To Export Error';
            Description = 'EDI';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDERS");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(90; "IN ORDERS Without Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN ORDERS Without Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017
                ININVOICHeader_GT.Reset();
                ININVOICHeader_GT.SetRange("Has Error", false);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INORDERSHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN ORDERS List", Database::"BET FN IN ORDERS Header", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(91; "IN ORDERS Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'IN ORDERS Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                ININVOICHeader_GT.Reset();
                ININVOICHeader_GT.SetRange("Has Error", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(INORDERSHeader_GT);
                CreateURL(2, Company, 1, Page::"BET FN IN ORDERS List", Database::"BET FN IN ORDERS Header", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(100; "JobQueue Ready"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue Ready';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();
                JobQueueEntry_GT.SetRange(Status, JobQueueEntry_GT.Status::Ready);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(101; "JobQueue In Process"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue In Process';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();
                JobQueueEntry_GT.SetRange(Status, JobQueueEntry_GT.Status::"In Process");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(102; "JobQueue Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue Error';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();
                JobQueueEntry_GT.SetRange(Status, JobQueueEntry_GT.Status::Error);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(103; "JobQueue On Hold"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue On Hold';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();
                JobQueueEntry_GT.SetRange(Status, JobQueueEntry_GT.Status::"On Hold");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(104; "JobQueue Finished"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue Finished';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();
                JobQueueEntry_GT.SetRange(Status, JobQueueEntry_GT.Status::Finished);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(105; "JobQueue Total"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'JobQueue Total';
            Description = 'JobQueue';

            trigger OnLookup()
            begin
                // BEDAV YB 22.02.2017 ...
                JobQueueEntry_GT.Reset();

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(JobQueueEntry_GT);
                CreateURL(2, Company, 1, Page::"Job Queue Entries", Database::"Job Queue Entry", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(110; "OUT PRICAT To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT PRICAT To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(111; "OUT PRICAT To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT PRICAT To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(112; "OUT PRICAT To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT PRICAT To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(113; "OUT PRICAT To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT PRICAT To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT PRICAT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(120; "OUT ORDRSP To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDRSP To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(121; "OUT ORDRSP To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDRSP To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(122; "OUT ORDRSP To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDRSP To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(123; "OUT ORDRSP To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT ORDRSP To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT ORDRSP");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(130; "OUT DESADV To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT DESADV To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(131; "OUT DESADV To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT DESADV To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(132; "OUT DESADV To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT DESADV To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(133; "OUT DESADV To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT DESADV To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT DESADV");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(140; "OUT INVOIC To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVOIC To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(141; "OUT INVOIC To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVOIC To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(142; "OUT INVOIC To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVOIC To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(143; "OUT INVOIC To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVOIC To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVOIC");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(150; "OUT INVRPT To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVRPT To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(151; "OUT INVRPT To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVRPT To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(152; "OUT INVRPT To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVRPT To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(153; "OUT INVRPT To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT INVRPT To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT INVRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(160; "OUT SLSRPT To Create"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT SLSRPT To Create';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(161; "OUT SLSRPT To Export"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT SLSRPT To Export';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", false);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(162; "OUT SLSRPT To Create Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT SLSRPT To Create Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Create);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(163; "OUT SLSRPT To Export Error"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'OUT SLSRPT To Export Error';
            Description = 'EDI, beterna BL 29.08.2017';

            trigger OnLookup()
            begin
                // beterna BL 29.08.2017 ...
                EDIExportHandler_GT.Reset();
                EDIExportHandler_GT.SetRange("Has Error", true);
                EDIExportHandler_GT.SetRange(Status, EDIExportHandler_GT.Status::Export);
                EDIExportHandler_GT.SetRange("EDI Document Type", EDIExportHandler_GT."EDI Document Type"::"OUT SLSRPT");

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(EDIExportHandler_GT);
                CreateURL(2, Company, 1, Page::"BET FN EDI Export Handler List", Database::"BET FN EDI Export Handler", RecordRef_GTR);
                // ... beterna BL 29.08.2017
            end;
        }
        field(202; "S. Shpt. Shipped Not Invoiced"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sales Shipment - Shipped Not Invoiced';
            Description = 'WWS';

            trigger OnLookup()
            var
                SalesShipmentHeader_LT: Record "Sales Shipment Header";
            begin
                // BEDAV YB 22.02.2017 ...
                SalesShipmentHeader_LT.Reset();
                SalesShipmentHeader_LT.SetCurrentKey("BET FN Shipped Not Invoiced");
                SalesShipmentHeader_LT.SetRange("BET FN Shipped Not Invoiced", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(SalesShipmentHeader_LT);
                CreateURL(2, Company, 1, Page::"Posted Sales Shipments", Database::"Sales Shipment Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(203; "P. Rcpt. Received Not Invoiced"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Purchase Receipt - Received Not Invoiced';
            Description = 'WWS';

            trigger OnLookup()
            var
                PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
            begin
                // BEDAV YB 22.02.2017 ...
                PurchRcptHeader_LT.Reset();
                PurchRcptHeader_LT.SetCurrentKey("BET FN Received Not Invoiced");
                PurchRcptHeader_LT.SetRange("BET FN Received Not Invoiced", true);

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(PurchRcptHeader_LT);
                CreateURL(2, Company, 1, Page::"Posted Purchase Receipts", Database::"Purch. Rcpt. Header", RecordRef_GTR);
                // ... BEDAV YB 22.02.2017
            end;
        }
        field(400; "Allow Posting From"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Posting From';
            Description = 'FICO, #807 BE.Terna FN FL 21.03.17';

            trigger OnLookup()
            begin
                // beterna FL 20.03.17 #807...
                GeneralLedgerSetup_GT.Reset();

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(GeneralLedgerSetup_GT);
                CreateURL(2, Company, 1, Page::"General Ledger Setup", Database::"General Ledger Setup", RecordRef_GTR);
                // ...beterna FL 20.03.17 #807
            end;
        }
        field(401; "Allow Posting To"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Posting To';
            Description = 'FICO, #807 BE.Terna FN FL 21.03.17';

            trigger OnLookup()
            begin
                // beterna FL 20.03.17 #807 ...
                GeneralLedgerSetup_GT.Reset();

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(GeneralLedgerSetup_GT);
                CreateURL(2, Company, 1, Page::"General Ledger Setup", Database::"General Ledger Setup", RecordRef_GTR);
                // ...beterna FL 20.03.17 #807
            end;
        }
        field(402; "Last Open Inv. Period Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Open Inv. Period Name';
            Description = 'FICO, #807 BE.Terna FN FL 21.03.17';

            trigger OnLookup()
            begin
                // beterna FL 20.03.17 #807 ...
                InventoryPeriod_GT.Reset();

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(InventoryPeriod_GT);
                CreateURL(2, Company, 1, Page::"Inventory Periods", Database::"Inventory Period", RecordRef_GTR);
                // ...beterna FL 20.03.17 #807
            end;
        }
        field(403; "Last Open Inv. Period End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Open Inv. Period Ending Date';
            Description = 'FICO, #807 BE.Terna FN FL 21.03.17';

            trigger OnLookup()
            begin
                // beterna FL 20.03.17 #807...
                InventoryPeriod_GT.Reset();

                Clear(RecordRef_GTR);
                RecordRef_GTR.GetTable(InventoryPeriod_GT);
                CreateURL(2, Company, 1, Page::"Inventory Periods", Database::"Inventory Period", RecordRef_GTR);
                // ...beterna FL 20.03.17 #807
            end;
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
        INPRICATHeader_GT: Record "BET FN IN PRICAT Header";
        INORDRSPHeader_GT: Record "BET FN IN ORDRSP Header";
        INDESADVHeader_GT: Record "BET FN IN DESADV Header";
        INSLSRPTHeader_GT: Record "BET FN IN SLSRPT Header";
        ININVRPTHeader_GT: Record "BET FN IN INVRPT Header";
        ININVOICHeader_GT: Record "BET FN IN INVOIC Header";
        INORDERSHeader_GT: Record "BET FN IN ORDERS Header";
        EDIExportHandler_GT: Record "BET FN EDI Export Handler";
        ICInboxTransaction_GT: Record "IC Inbox Transaction";
        JobQueueEntry_GT: Record "Job Queue Entry";
        GeneralLedgerSetup_GT: Record "General Ledger Setup";
        InventoryPeriod_GT: Record "Inventory Period";
        RecordRef_GTR: RecordRef;

    [Scope('OnPrem')]
    procedure CreateICControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        ICSetup_LT: Record "BET FN Intercompany Setup";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
    begin
        DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange("Show in IC Control Center", true);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                ICSetup_LT.ChangeCompany(ControlLineCompanySetup_LT."Company Name");
                if ICSetup_LT.Get() then begin
                    InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");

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

    end;

    [Scope('OnPrem')]
    procedure CreateJobQueueControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        JobQueueEntry: Record "Job Queue Entry";
    begin
        DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange("Show in Job Que Contol Center", true);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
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

    end;

    [Scope('OnPrem')]
    procedure CreateEDIControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in EDI Control Center", true);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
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
        end

    end;

    [Scope('OnPrem')]
    procedure CreateWWSControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LocationFilter_L: Text;
        UpdateListMsg: Label 'Update List: ';
    begin
        LocationFilter_L := '';
        LocationFilter_L := ControlLine_PT.CalcTransitLocationFilter();

        DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in WWS Control Center", true);
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ControlLineCompanySetup_LT.Count(), UpdateListMsg);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                DialogMgt_LC.UpdateDialog(0);

                InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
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

    [Scope('OnPrem')]
    procedure CreateFICOControlLines(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    var
        ControlLineCompanySetup_LT: Record "BET FN Control Line Co Setup";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        InventoryPeriod_LT: Record "Inventory Period";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LocationFilter_L: Text;
        UpdateListMsg: Label 'Update List: ';
    begin
        // beterna FL 20.03.17 #807...
        LocationFilter_L := '';
        LocationFilter_L := ControlLine_PT.CalcTransitLocationFilter();

        DeleteLinesBefore(ControlLine_PT, InitLines_P);

        ControlLineCompanySetup_LT.Reset();
        ControlLineCompanySetup_LT.SetRange(ControlLineCompanySetup_LT."Show in FICO Control Center", true);
        Clear(DialogMgt_LC);
        DialogMgt_LC.OpenDialog(ControlLineCompanySetup_LT.Count(), UpdateListMsg);
        if ControlLineCompanySetup_LT.Find('-') then begin
            repeat
                DialogMgt_LC.UpdateDialog(0);

                InitLine(ControlLine_PT, ControlLineCompanySetup_LT."Company Name");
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

        // ...beterna FL 20.03.17 #807
    end;

    local procedure InitLine(var ControlLine_PT: Record "BET FN Control Line"; CompanyName_P: Text[50])
    begin
        ControlLine_PT.Init();
        ControlLine_PT.Company := CompanyName_P;
        ControlLine_PT.Insert();

    end;

    local procedure DeleteLinesBefore(var ControlLine_PT: Record "BET FN Control Line"; InitLines_P: Boolean)
    begin
        if InitLines_P and IsTemporary() then begin
            ControlLine_PT.Reset();
            ControlLine_PT.DeleteAll();
        end;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure CreateURL(ClientType_P: Option Current,Default,Windows,Web,SOAP,ODATA; Company_P: Text; ObjectType_P: Option "Table","Page","Report","Codeunit","Query","XMLport"; ObjectID_P: Integer; RecordID_P: Integer; var RecRef_PTR: RecordRef)
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        JobQueueEntry_LT: Record "Job Queue Entry";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        InventoryPeriod_LT: Record "Inventory Period";
        URL_L: Text;
    begin
        // BEDAV YB 22.02.2017 #874 ...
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
                        RunURL(URL_L);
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, PurchRcptHeader_LT);
                end;

            // #807 BE.Terna FN FL 20.03.17 Kontrollzeilen für FICO...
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
                        RunURL(URL_L)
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
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, InventoryPeriod_LT);
                end;
            // ...#807 BE.Terna FN FL 20.03.17 Kontrollzeilen für FICO

            else begin
                    URL_L := GetUrl(ClientType::Windows, Company_P, ObjectType::Page, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P);
                end;
        end;
        // ...BEDAV YB 22.02.2017
    end;

    [Scope('OnPrem')]
    procedure RunURL(URL_P: Text)
    begin
        // BEDAV YB 22.02.2017 #874...
        if URL_P <> '' then
            HyperLink(URL_P);
        // ...BEDAV YB 22.02.2017
    end;
}

