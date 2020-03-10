table 5079320 Printjob
{
    // BEDAV USC 05.02.14: TableData Item Ledger Entry=m,TableData Reservation Entry=m
    // BEDAV SF 19.02.16 Document typ um Auftrag erweitert
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 6 No. Series

    Caption = 'Printjob';
    DataCaptionFields = "No.";
    DrillDownPageID = "Printjob List";
    LookupPageID = "Printjob List";
    Permissions = TableData "Item Ledger Entry" = m,
                  TableData "Reservation Entry" = m;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT.Printjobs);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "From Item"; Code[20])
        {
            Caption = 'From Item';
            TableRelation = Item;

            trigger OnValidate()
            var
                FashItem: Record Item;
            begin
                if "From Item" <> '' then
                    if ("To Item" = '') or ("To Item" < "From Item") then
                        "To Item" := "From Item";

                if "Label Type" = '' then begin
                    FashItem.Get("From Item");
                    "Label Type" := FashItem."Label Type";
                end;
            end;
        }
        field(3; "To Item"; Code[20])
        {
            Caption = 'To Item';
            TableRelation = Item;
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Prepared,Finished';
            OptionMembers = Open,Prepared,Finished;
        }
        field(5; Printers; Code[20])
        {
            Caption = 'Printers';
        }
        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(7; "No. of Labels"; Decimal)
        {
            CalcFormula = Sum ("Printjob Entry".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'No. of Labels';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Yet To Print"; Decimal)
        {
            CalcFormula = Sum ("Printjob Entry".Quantity WHERE("Document No." = FIELD("No."),
                                                               Printed = CONST(0)));
            Caption = 'Yet To Print';
            DecimalPlaces = 0 : 3;
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Only Store Place"; Code[10])
        {
            Caption = 'Only Store Place';
            TableRelation = Location;
        }
        field(11; "Document Date"; Date)
        {
            Caption = 'Document Date';
            Editable = false;
        }
        field(12; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Purchase Order,Whs. Receipt,Whs. Shipment,Price Management,Sales Order';
            OptionMembers = " ","Purchase Order","Whs. Receipt","Whs. Shipment","Price Management","Sales Order";
        }
        field(13; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
            Description = 'USC 06.11.13 Option Preisverwaltung ergänzt';
            TableRelation = IF ("Document Type" = CONST("Purchase Order")) "Purchase Header"."No." WHERE("Document Type" = CONST(Order))
            ELSE
            IF ("Document Type" = CONST("Whs. Receipt")) "Warehouse Receipt Header"
            ELSE
            IF ("Document Type" = CONST("Whs. Shipment")) "Warehouse Shipment Header"
            ELSE
            IF ("Document Type" = CONST("Price Management")) "Price Management"."No.";
        }
        field(16; "User ID"; Code[50])
        {
            Caption = 'User ID';
            Editable = false;
        }
        field(17; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            TableRelation = "Label Type";
        }
        field(20; "Print Copy"; Boolean)
        {
            Caption = 'Print Copy';
            InitValue = false;
        }
        field(21; "Ident Numbers Filter"; Code[10])
        {
            Caption = 'Ident Numbers Filter';
            FieldClass = FlowFilter;
        }
        field(22; "No. of Items"; Integer)
        {
            CalcFormula = Count ("Printjob Item" WHERE("Document No." = FIELD("No.")));
            Caption = 'No. of Items';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "One Piece One Line"; Boolean)
        {
            Caption = 'One Piece One Line';
        }
        field(101; "Confirm printjob"; Boolean)
        {
            Caption = 'Confirm printjob';
            InitValue = true;
        }
        field(102; "Fashion Date"; Date)
        {
            Caption = 'Fashion Date';
        }
        field(200; "Sales Code"; Code[20])
        {
            Caption = 'Sales Code';
            TableRelation = IF ("Sales Type" = CONST("Customer Price Group")) "Customer Price Group"
            ELSE
            IF ("Sales Type" = CONST(Customer)) Customer
            ELSE
            IF ("Sales Type" = CONST(Campaign)) Campaign;
        }
        field(201; "Sales Type"; Option)
        {
            Caption = 'Sales Type';
            OptionCaption = 'Customer,Customer Price Group,All Customers,Campaign';
            OptionMembers = Customer,"Customer Price Group","All Customers",Campaign;
        }
        field(202; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(203; "Price Startdate"; Date)
        {
            Caption = 'Price Startdate';
        }
        field(210; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Description = 'USC 06.11.13';
            Editable = false;
            TableRelation = Location;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Document Type", "Source Document No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        DeletePrintjobQst: Label 'Delete Printjob?';
    begin
        CalcFields("Yet To Print");
        if "Yet To Print" <> 0 then
            if not "Print Copy" then
                if not Confirm(DeletePrintjobQst, false) then
                    exit
                else begin
                    PrintjobEntries_GT.SetRange("Document No.", "No.");
                    PrintjobEntries_GT.SetRange(Printed, 0);
                    if PrintjobEntries_GT.Find('-') then
                        repeat
                            if ItemLedgerEntry_GT.Get(PrintjobEntries_GT."Source Document Line No.") then begin
                                ItemLedgerEntry_GT.Printed := ItemLedgerEntry_GT.Printed - PrintjobEntries_GT.Quantity;
                                if ItemLedgerEntry_GT.Printed < 0 then
                                    ItemLedgerEntry_GT.Printed := 0;
                                ItemLedgerEntry_GT.Modify();
                            end;
                            if ReservationEntry_GT.Get(PrintjobEntries_GT."Reservation Entry No.", true) then begin
                                ReservationEntry_GT.Printed := ReservationEntry_GT.Printed - PrintjobEntries_GT.Quantity;
                                if ReservationEntry_GT.Printed < 0 then
                                    ReservationEntry_GT.Printed := 0;
                                ReservationEntry_GT.Modify();
                            end;
                        until PrintjobEntries_GT.Next() = 0;
                end;

        PrintjobItem_GT.SetRange("Document No.", "No.");
        PrintjobItem_GT.DeleteAll(true);

        PrintjobEntries_GT.SetRange("Document No.", "No.");
        PrintjobEntries_GT.SetRange(Printed);
        PrintjobEntries_GT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        "Only Store Place" := FashionSetup_GT."Central Warehouse Retail";
        if "No." = '' then begin
            FashionSetup_GT.TestField(Printjobs);
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT.Printjobs, xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Fashion Date" := WorkDate();
        "One Piece One Line" := FashionSetup_GT."Printjob One Piece One Line";

        "Price Startdate" := WorkDate();
    end;

    var
        ItemLedgerEntry_GT: Record "Item Ledger Entry";
        FashionSetup_GT: Record "Fashion Setup";
        PrintjobEntries_GT: Record "Printjob Entry";
        PrintjobItem_GT: Record "Printjob Item";
        Printjob_GT: Record Printjob;
        ReservationEntry_GT: Record "Reservation Entry";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;
        
    [Scope('OnPrem')]
    procedure AssistEdit(OldPrintjob_PT: Record Printjob): Boolean
    begin
        with Printjob_GT do begin
            Printjob_GT := Rec;
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Printjobs);
            if NoSeriesMgmt_GC.SelectSeries(FashionSetup_GT.Printjobs, OldPrintjob_PT."No. Series",
               "No. Series")
            then begin
                FashionSetup_GT.Get();
                FashionSetup_GT.TestField(Printjobs);
                NoSeriesMgmt_GC.SetSeries("No.");
                Rec := Printjob_GT;
                exit(true);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ResetStatus(var PrintJobHeader_PT: Record Printjob)
    var
        PrintjobEntry_LT: Record "Printjob Entry";
    begin
        PrintJobHeader_PT.Status := PrintJobHeader_PT.Status::Open;
        PrintJobHeader_PT.Modify();
        PrintjobEntry_LT.SetRange("Document No.", PrintJobHeader_PT."No.");
        PrintjobEntry_LT.ModifyAll(Printed, 0);
    end;
}

