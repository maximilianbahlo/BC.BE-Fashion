/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
table 5079392 "BET FN Price List Whole Sale"
{
    Caption = 'Price List Whole Sale';
    DrillDownPageID = "BET FN Price Lists Whole Sale";
    LookupPageID = "BET FN Price Lists Whole Sale";

    fields
    {
        field(1; "Price List Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price List Code';

            trigger OnValidate()
            begin
                if "Price List Code" <> xRec."Price List Code" then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT."Whole Sale Price List");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(3; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(5; "Season Text"; Text[30])
        {

            CalcFormula = Lookup("BET FN Season".Description WHERE(Code = FIELD(Season)));
            Caption = 'Season Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group';
            TableRelation = "Customer Price Group";

            trigger OnValidate()
            var
                PriceGroupModificationNotAllowedErr: Label 'Modifying the Price group is not allowed after Calculation.';
            begin
                if "Price Group" <> xRec."Price Group" then begin
                    PrListLine_GT.Reset();
                    PrListLine_GT.SetRange("Price List Code", "Price List Code");
                    if PrListLine_GT.Find('-') then
                        Error(PriceGroupModificationNotAllowedErr);
                end;
            end;
        }
        field(7; "No. Series"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
        }
        field(8; "Price List Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Price List Type';
            OptionCaption = 'Item,Variant';
            OptionMembers = Item,Variant;
        }
        field(14; Collection; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Collection';

            trigger OnValidate()
            var
                CollectionModificationNotAllowedErr: Label 'Modifying the Collection is not allowed after Calculation.';
            begin
                if Collection <> xRec.Collection then begin
                    PrListLine_GT.Reset();
                    PrListLine_GT.SetRange("Price List Code", "Price List Code");
                    if PrListLine_GT.Find('-') then
                        Error(CollectionModificationNotAllowedErr);
                end;
            end;
        }
        field(300; "Calculation Model"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Model';
            TableRelation = "BET FN Calculation Regulation";

            trigger OnValidate()
            var
                CalculationModelModificationNotAllowedErr: Label 'Modifying the Calculation Model is not allowed after Calculation.';
            begin
                if "Calculation Model" <> xRec."Calculation Model" then begin
                    PrListLine_GT.Reset();
                    PrListLine_GT.SetRange("Price List Code", "Price List Code");
                    if PrListLine_GT.Find('-') then
                        Error(CalculationModelModificationNotAllowedErr);
                end;
            end;
        }
        field(301; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Confirmed';
            OptionMembers = Open,Confirmed;
        }
        field(302; "Verifying Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Verifying Date';
            Editable = false;
        }
        field(303; "Verified by User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Verified by User ID';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Price List Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        PrListLine_GT.SetRange("Price List Code", "Price List Code");
        PrListLine_GT.DeleteAll();

        if "Price List Code" <> '' then begin
            SalesPrice_GT.Reset();
            SalesPrice_GT.SetCurrentKey("BET FN Price List Code");
            SalesPrice_GT.SetRange("BET FN Price List Code", "Price List Code");
            SalesPrice_GT.DeleteAll();
        end;
    end;

    trigger OnInsert()
    begin
        if "Price List Code" = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Whole Sale Price List");
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT."Whole Sale Price List", xRec."No. Series", 0D, "Price List Code", "No. Series");
        end;
        "Start Date" := WorkDate();
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        PrListHeader_GT: Record "BET FN Price List Whole Sale";
        PrListLine_GT: Record "BET FN Price List Ln Whl Sale";
        SalesPrice_GT: Record "Sales Price";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(OldPriceList_PT: Record "BET FN Price List Whole Sale"): Boolean
    begin
        PrListHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField("Whole Sale Price List");
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT."Whole Sale Price List", OldPriceList_PT."No. Series", PrListHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Whole Sale Price List");
            NoSeriesMgt_GC.SetSeries(PrListHeader_GT."Price List Code");
            Rec := PrListHeader_GT;
            exit(true);
        end;

    end;
}

