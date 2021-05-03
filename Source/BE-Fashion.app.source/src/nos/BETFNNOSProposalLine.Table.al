/// <summary>
/// [nos]
/// Modules: 
/// </summary>
table 5079375 "BET FN NOS Proposal Line"
{
    // BEDAV LT 27.07.09 Vendor Name 30->50
    // BEDAV USC 13.05.14 Colour Text => Colour Description
    // BEDAV USC 29.10.15 Anpassung an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 06.09.19 #1346 Zuordnung in Fkt. GetLot angepasst

    Caption = 'NOS Proposal Line';
    DrillDownPageID = "BET FN NOS Proposal Line List";
    LookupPageID = "BET FN NOS Proposal Line List";

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if "Item No." = '' then
                    Init()
                else begin
                    FashItem_GT.Get("Item No.");
                    Description := FashItem_GT.Description;
                    "Description 2" := FashItem_GT."Description 2";
                    "Item Category Code" := FashItem_GT."Item Category Code";
                    Season := FashItem_GT."BET FN Season";
                    "Vendor No." := FashItem_GT."Vendor No.";
                    "Unit Cost" := FashItem_GT."Unit Cost";
                    GetSalesPrice(Rec);
                end;
            end;
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(5; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 29.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(6; "Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 29.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                Cnt: Integer;
            begin
                case "Line Type" of
                    "Line Type"::Size:
                        begin
                            LineNo_G := "Line No.";
                            FillSizes();
                            LotLine_GT.SetRange("Line Type", LotLine_GT."Line Type"::Colour);
                            LotLine_GT.SetRange("Item No.", "Item No.");
                            LotLine_GT.SetRange("Size Run", "Size Run");
                            LotLine_GT.SetRange(Colour, Colour);
                            if LotLine_GT.Find('-') then
                                if LotLine_GT.Count() = 1 then begin
                                    GetLotLine("Item No.", "Size Run", Colour, LotLine_GT."Lot Code");
                                    Insert();
                                    Next(-1);
                                end else begin
                                    Cnt := LotLine_GT.Count();
                                    repeat
                                        GetLotLine("Item No.", "Size Run", Colour, LotLine_GT."Lot Code");
                                        Insert();
                                        Cnt := Cnt - 1;
                                        if Cnt > 0 then begin
                                            InsertSizeLine(LineNo_G);
                                            Insert();
                                        end;
                                    until LotLine_GT.Next() = 0;
                                end;
                        end;
                end;
            end;
        }
        field(8; "Pos."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Pos.';
        }
        field(9; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line type';
            OptionCaption = 'Size,Lot,Quantity,Empty';
            OptionMembers = Size,Lot,Quantity,Empty;
        }
        field(10; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';

            trigger OnLookup()
            begin
                LotLine2_GT.SetRange("Item No.", "Item No.");
                LotLine2_GT.SetRange(Colour, Colour);
                LotLine2_GT.SetRange("Size Run", "Size Run");
                LotLine2_GT.SetRange("Line Type", LotLine2_GT."Line Type"::Colour);
                if LotLine2_GT.Find('-') then
                    if Page.RunModal(0, LotLine2_GT) = Action::LookupOK then
                        Validate("Lot Code", LotLine2_GT."Lot Code");
            end;

            trigger OnValidate()
            begin
                case "Line Type" of
                    "Line Type"::Lot:
                        GetLotLine("Item No.", "Size Run", Colour, "Lot Code");
                end;
            end;
        }
        field(12; "Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Price Group';
            Editable = false;
            TableRelation = "Customer Price Group";
        }
        field(13; "Description 2"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
        }
        field(17; "Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(21; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 1") then begin
                        "Field 1" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(22; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 2") then begin
                        "Field 2" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(23; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 3") then begin
                        "Field 3" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(24; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 4") then begin
                        "Field 4" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(25; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 5") then begin
                        "Field 5" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(26; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 6") then begin
                        "Field 6" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(27; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 7") then begin
                        "Field 7" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(28; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 8") then begin
                        "Field 8" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(29; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 9") then begin
                        "Field 9" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(30; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 10") then begin
                        "Field 10" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(31; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 11") then begin
                        "Field 11" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(32; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 12") then begin
                        "Field 12" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(33; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 13") then begin
                        "Field 13" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(34; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 14") then begin
                        "Field 14" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(35; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 15") then begin
                        "Field 15" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(36; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 16") then begin
                        "Field 16" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(37; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 17") then begin
                        "Field 17" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(38; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 18") then begin
                        "Field 18" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(39; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 19") then begin
                        "Field 19" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(40; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 20") then begin
                        "Field 20" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(51; "Total Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 3;
            Editable = false;

            trigger OnValidate()
            begin
                "Unit Cost Amount" := "Total Quantity" * "Unit Cost";
                "Whole Sales Amount" := "Total Quantity" * "Unit Price";
                "Gross Sales Amount" := "Total Quantity" * "Gross Sales Price";
            end;
        }
        field(52; "Unit Cost"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Unit Cost';
            Editable = false;
        }
        field(53; "Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Unit Price';
            DecimalPlaces = 2 : 5;
            Description = 'EK des Händlers';
            Editable = false;
            MinValue = 0;
        }
        field(55; "Gross Sales Price"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Gross Sales Price';
        }
        field(56; "Unit Cost Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Unit Cost Amount';
            Editable = false;
        }
        field(57; "Whole Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Whole Sales Amount';
            DecimalPlaces = 2 : 5;
            Description = 'EK des Händlers';
            Editable = false;
            MinValue = 0;
        }
        field(58; "Gross Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Gross Sales Amount';
            Editable = false;
        }
        field(60; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(81; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date';
        }
        field(83; "Lead Time"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Lead Time';
            DateFormula = true;
        }
        field(84; "Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;
        }
        field(101; "Vendor Name"; Text[100])
        {

            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(121; "Field 21"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 21';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 21") then begin
                        "Field 21" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(122; "Field 22"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 22';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 22") then begin
                        "Field 22" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(123; "Field 23"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 23';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 23") then begin
                        "Field 23" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(124; "Field 24"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 24';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 24") then begin
                        "Field 24" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(125; "Field 25"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 25';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 25") then begin
                        "Field 25" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(126; "Field 26"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 26';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 26") then begin
                        "Field 26" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(127; "Field 27"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 27';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 27") then begin
                        "Field 27" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(128; "Field 28"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 28';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 28") then begin
                        "Field 28" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(129; "Field 29"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 29';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 29") then begin
                        "Field 29" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(130; "Field 30"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 30';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 30") then begin
                        "Field 30" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(131; "Field 31"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 31';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 31") then begin
                        "Field 31" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(132; "Field 32"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 32';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 32") then begin
                        "Field 32" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(133; "Field 33"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 33';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 33") then begin
                        "Field 33" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(134; "Field 34"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 34';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 34") then begin
                        "Field 34" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(135; "Field 35"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 35';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 35") then begin
                        "Field 35" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(136; "Field 36"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 36';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 36") then begin
                        "Field 36" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(137; "Field 37"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 37';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 37") then begin
                        "Field 37" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(138; "Field 38"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 38';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 38") then begin
                        "Field 38" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(139; "Field 39"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 39';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 39") then begin
                        "Field 39" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
        field(140; "Field 40"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 40';

            trigger OnValidate()
            begin
                if "Line Type" = "Line Type"::Quantity then begin
                    if not Evaluate(NewQty_G, "Field 40") then begin
                        "Field 40" := '';
                        NewQty_G := 0;
                    end;
                    CalculateSum(Rec);
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Document No.", "Pos.")
        {
        }
        key(Key3; "Document No.", Season)
        {
        }
        key(Key4; "Document No.", Description)
        {
        }
        key(Key5; "Document No.", "Line Type")
        {
            SumIndexFields = "Total Quantity", "Unit Cost Amount", "Whole Sales Amount", "Gross Sales Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Pos." = 0 then begin
            NOSPropLine_GT.Reset();
            NOSPropLine_GT.SetCurrentKey(NOSPropLine_GT."Document No.", NOSPropLine_GT."Pos.");
            NOSPropLine_GT.SetRange(NOSPropLine_GT."Document No.", "Document No.");
            if not NOSPropLine_GT.Find('+') then
                "Pos." := 1
            else
                "Pos." := NOSPropLine_GT."Pos." + 1;
        end;
    end;

    trigger OnModify()
    begin
        NOSProposalHeader_GT.Get("Document No.");
        NOSProposalHeader_GT.TestField(Status, NOSProposalHeader_GT.Status::Open);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can only delete the record and enter a new.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        SizesAssi_GT: Record "BET FN Sizes Assigned";
        FashItem_GT: Record Item;
        LotLine_GT: Record "BET FN Lot Line";
        LotLine1_GT: Record "BET FN Lot Line";
        NOSPropLine_GT: Record "BET FN NOS Proposal Line";
        LotLine2_GT: Record "BET FN Lot Line";
        NOSProposalHeader_GT: Record "BET FN NOS Proposal Header";
        Size_G: array[40] of Code[10];
        LotSize_G: array[40] of Code[10];
        LotQty_G: array[40] of Integer;
        Counter_G: Integer;
        Counter1_G: Integer;
        Quantity_G: array[40] of Integer;
        NewQty_G: Integer;
        LineNo_G: Integer;

    [Scope('OnPrem')]
    procedure FillSizes()
    begin
        SizesAssi_GT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssi_GT.SetRange(SizesAssi_GT."Size Run", "Size Run");
        Counter_G := 1;
        if SizesAssi_GT.Find('-') then
            repeat
                Size_G[Counter_G] := SizesAssi_GT.Size;
                Counter_G := Counter_G + 1;
            until SizesAssi_GT.Next() = 0;

        "Lot Code" := '';
        "Field 1" := Size_G[1];
        "Field 2" := Size_G[2];
        "Field 3" := Size_G[3];
        "Field 4" := Size_G[4];
        "Field 5" := Size_G[5];
        "Field 6" := Size_G[6];
        "Field 7" := Size_G[7];
        "Field 8" := Size_G[8];
        "Field 9" := Size_G[9];
        "Field 10" := Size_G[10];
        "Field 11" := Size_G[11];
        "Field 12" := Size_G[12];
        "Field 13" := Size_G[13];
        "Field 14" := Size_G[14];
        "Field 15" := Size_G[15];
        "Field 16" := Size_G[16];
        "Field 17" := Size_G[17];
        "Field 18" := Size_G[18];
        "Field 19" := Size_G[19];
        "Field 20" := Size_G[20];
        // beterna CLI 19.05.20 #1405...
        "Field 21" := Size_G[21];
        "Field 22" := Size_G[22];
        "Field 23" := Size_G[23];
        "Field 24" := Size_G[24];
        "Field 25" := Size_G[25];
        "Field 26" := Size_G[26];
        "Field 27" := Size_G[27];
        "Field 28" := Size_G[28];
        "Field 29" := Size_G[29];
        "Field 30" := Size_G[30];
        "Field 31" := Size_G[31];
        "Field 32" := Size_G[32];
        "Field 33" := Size_G[33];
        "Field 34" := Size_G[34];
        "Field 35" := Size_G[35];
        "Field 36" := Size_G[36];
        "Field 37" := Size_G[37];
        "Field 38" := Size_G[38];
        "Field 39" := Size_G[39];
        "Field 40" := Size_G[40];
        // ...beterna CLI 19.05.20
    end;

    [Scope('OnPrem')]
    procedure GetLotLine(Type_P: Code[10]; SizeRun_P: Code[10]; Colour_P: Code[35]; LotNo_P: Code[10])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        GetLot(Type_P, SizeRun_P, Colour_P, LotNo_P);
        GetSize(SizeRun_P, Colour_P);
        // beterna CLI 19.05.20 #1405...
        // statt:
        // for Counter_G := 1 to 40 do
        //   for Counter1_G := 1 to 40 do
        for Counter_G := 1 to 40 do
            for Counter1_G := 1 to 40 do
                // ...beterna CLI 19.05.20
                if Size_G[Counter_G] = LotSize_G[Counter1_G] then
                    Quantity_G[Counter_G] := LotQty_G[Counter1_G];
        if "Line Type" <> "Line Type"::Lot then begin
            "Line Type" := "Line Type"::Lot;
            "Line No." := "Line No." + 10000;
            Validate("Item No.", Type_P);
            Validate(Colour, Colour_P);
        end;
        "Lot Code" := LotNo_P;
        if Quantity_G[1] <> 0 then
            "Field 1" := Format(Quantity_G[1])
        else
            "Field 1" := '';
        if Quantity_G[2] <> 0 then
            "Field 2" := Format(Quantity_G[2])
        else
            "Field 2" := '';
        if Quantity_G[3] <> 0 then
            "Field 3" := Format(Quantity_G[3])
        else
            "Field 3" := '';
        if Quantity_G[4] <> 0 then
            "Field 4" := Format(Quantity_G[4])
        else
            "Field 4" := '';
        if Quantity_G[5] <> 0 then
            "Field 5" := Format(Quantity_G[5])
        else
            "Field 5" := '';
        if Quantity_G[6] <> 0 then
            "Field 6" := Format(Quantity_G[6])
        else
            "Field 6" := '';
        if Quantity_G[7] <> 0 then
            "Field 7" := Format(Quantity_G[7])
        else
            "Field 7" := '';
        if Quantity_G[8] <> 0 then
            "Field 8" := Format(Quantity_G[8])
        else
            "Field 8" := '';
        if Quantity_G[9] <> 0 then
            "Field 9" := Format(Quantity_G[9])
        else
            "Field 9" := '';
        if Quantity_G[10] <> 0 then
            "Field 10" := Format(Quantity_G[10])
        else
            "Field 10" := '';
        if Quantity_G[11] <> 0 then
            "Field 11" := Format(Quantity_G[11])
        else
            "Field 11" := '';
        if Quantity_G[12] <> 0 then
            "Field 12" := Format(Quantity_G[12])
        else
            "Field 12" := '';
        if Quantity_G[13] <> 0 then
            "Field 13" := Format(Quantity_G[13])
        else
            "Field 13" := '';
        if Quantity_G[14] <> 0 then
            "Field 14" := Format(Quantity_G[14])
        else
            "Field 14" := '';
        if Quantity_G[15] <> 0 then
            "Field 15" := Format(Quantity_G[15])
        else
            "Field 15" := '';
        if Quantity_G[16] <> 0 then
            "Field 16" := Format(Quantity_G[16])
        else
            "Field 16" := '';
        if Quantity_G[17] <> 0 then
            "Field 17" := Format(Quantity_G[17])
        else
            "Field 17" := '';
        if Quantity_G[18] <> 0 then
            "Field 18" := Format(Quantity_G[18])
        else
            "Field 18" := '';
        if Quantity_G[19] <> 0 then
            "Field 19" := Format(Quantity_G[19])
        else
            "Field 19" := '';
        if Quantity_G[20] <> 0 then
            "Field 20" := Format(Quantity_G[20])
        else
            "Field 20" := '';
        // beterna CLI 19.05.20 #1405...
        IF Quantity_G[21] <> 0 THEN
            "Field 21" := Format(Quantity_G[21])
        ELSE
            "Field 21" := '';
        IF Quantity_G[22] <> 0 THEN
            "Field 22" := Format(Quantity_G[22])
        ELSE
            "Field 22" := '';
        IF Quantity_G[23] <> 0 THEN
            "Field 23" := Format(Quantity_G[23])
        ELSE
            "Field 23" := '';
        IF Quantity_G[24] <> 0 THEN
            "Field 24" := Format(Quantity_G[24])
        ELSE
            "Field 24" := '';
        IF Quantity_G[25] <> 0 THEN
            "Field 25" := Format(Quantity_G[25])
        ELSE
            "Field 25" := '';
        IF Quantity_G[26] <> 0 THEN
            "Field 26" := Format(Quantity_G[26])
        ELSE
            "Field 26" := '';
        IF Quantity_G[27] <> 0 THEN
            "Field 27" := Format(Quantity_G[27])
        ELSE
            "Field 27" := '';
        IF Quantity_G[28] <> 0 THEN
            "Field 28" := Format(Quantity_G[28])
        ELSE
            "Field 28" := '';
        IF Quantity_G[29] <> 0 THEN
            "Field 29" := Format(Quantity_G[29])
        ELSE
            "Field 29" := '';
        IF Quantity_G[30] <> 0 THEN
            "Field 30" := Format(Quantity_G[30])
        ELSE
            "Field 30" := '';
        IF Quantity_G[31] <> 0 THEN
            "Field 31" := Format(Quantity_G[31])
        ELSE
            "Field 31" := '';
        IF Quantity_G[32] <> 0 THEN
            "Field 32" := Format(Quantity_G[32])
        ELSE
            "Field 32" := '';
        IF Quantity_G[33] <> 0 THEN
            "Field 33" := Format(Quantity_G[33])
        ELSE
            "Field 33" := '';
        IF Quantity_G[34] <> 0 THEN
            "Field 34" := Format(Quantity_G[34])
        ELSE
            "Field 34" := '';
        IF Quantity_G[35] <> 0 THEN
            "Field 35" := Format(Quantity_G[35])
        ELSE
            "Field 35" := '';
        IF Quantity_G[36] <> 0 THEN
            "Field 36" := Format(Quantity_G[36])
        ELSE
            "Field 36" := '';
        IF Quantity_G[37] <> 0 THEN
            "Field 37" := Format(Quantity_G[37])
        ELSE
            "Field 37" := '';
        IF Quantity_G[38] <> 0 THEN
            "Field 38" := Format(Quantity_G[38])
        ELSE
            "Field 38" := '';
        IF Quantity_G[39] <> 0 THEN
            "Field 39" := Format(Quantity_G[39])
        ELSE
            "Field 39" := '';
        IF Quantity_G[40] <> 0 THEN
            "Field 40" := Format(Quantity_G[40])
        ELSE
            "Field 40" := '';
        // ...beterna CLI 19.05.20
    end;

    [Scope('OnPrem')]
    procedure GetLot(Type_P: Code[10]; SizeRun_P: Code[10]; Colour_P: Code[35]; LotNo_P: Code[10])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        LotLine_GT.Reset();
        LotLine1_GT.Reset();
        LotLine_GT.SetRange("Line Type", LotLine_GT."Line Type"::Size);
        LotLine1_GT.SetRange("Line Type", LotLine1_GT."Line Type"::Colour);
        if Colour_P <> '' then
            LotLine1_GT.SetRange(Colour, Colour_P);
        if SizeRun_P <> '' then begin
            LotLine_GT.SetRange("Size Run", SizeRun_P);
            LotLine1_GT.SetRange("Size Run", SizeRun_P);
        end;
        LotLine_GT.SetRange("Item No.", Type_P);
        LotLine1_GT.SetRange("Item No.", Type_P);
        if LotNo_P <> '' then
            LotLine1_GT.SetRange("Lot Code", LotNo_P);
        if LotLine_GT.Find('-') and LotLine1_GT.Find('-') then begin
            LotSize_G[1] := LotLine_GT."Field 1";
            Counter_G := 0;
            if LotLine1_GT."Field 1" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 1");
            LotQty_G[1] := Counter_G;
            LotSize_G[2] := LotLine_GT."Field 2";
            Counter_G := 0;
            if LotLine1_GT."Field 2" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 2");
            LotQty_G[2] := Counter_G;
            LotSize_G[3] := LotLine_GT."Field 3";
            Counter_G := 0;
            if LotLine1_GT."Field 3" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 3");
            LotQty_G[3] := Counter_G;
            LotSize_G[4] := LotLine_GT."Field 4";
            Counter_G := 0;
            if LotLine1_GT."Field 4" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 4");
            LotQty_G[4] := Counter_G;
            LotSize_G[5] := LotLine_GT."Field 5";
            Counter_G := 0;
            if LotLine1_GT."Field 5" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 5");
            LotQty_G[5] := Counter_G;
            LotSize_G[6] := LotLine_GT."Field 6";
            Counter_G := 0;
            if LotLine1_GT."Field 6" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 6");
            LotQty_G[6] := Counter_G;
            LotSize_G[7] := LotLine_GT."Field 7";
            Counter_G := 0;
            if LotLine1_GT."Field 7" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 7");
            LotQty_G[7] := Counter_G;
            LotSize_G[8] := LotLine_GT."Field 8";
            Counter_G := 0;
            if LotLine1_GT."Field 8" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 8");
            LotQty_G[8] := Counter_G;
            LotSize_G[9] := LotLine_GT."Field 9";
            Counter_G := 0;
            if LotLine1_GT."Field 9" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 9");
            LotQty_G[9] := Counter_G;
            LotSize_G[10] := LotLine_GT."Field 10";
            Counter_G := 0;
            if LotLine1_GT."Field 10" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 10");
            LotQty_G[10] := Counter_G;

            // beterna CLI 06.09.19... #1346
            //  LotSize_G[11] := LotLine_GT."Field 14";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 14" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 14");
            //  LotQty_G[11] := Counter_G;
            //  LotSize_G[12] := LotLine_GT."Field 15";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 15" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 15");
            //  LotQty_G[12] := Counter_G;
            //  LotSize_G[13] := LotLine_GT."Field 16";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 16" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 16");
            //  LotQty_G[13] := Counter_G;
            //  LotSize_G[14] := LotLine_GT."Field 17";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 17" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 17");
            //  LotQty_G[14] := Counter_G;
            //  LotSize_G[15] := LotLine_GT."Field 18";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 18" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 18");
            //  LotQty_G[15] := Counter_G;
            //  LotSize_G[16] := LotLine_GT."Field 19";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 19" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 19");
            //  LotQty_G[16] := Counter_G;
            //  LotSize_G[17] := LotLine_GT."Field 20";
            //  Counter_G := 0;
            //  IF LotLine1_GT."Field 20" <> '' THEN
            //    EVALUATE(Counter_G,LotLine1_GT."Field 20");
            //  LotQty_G[17] := Counter_G;

            LotSize_G[11] := LotLine_GT."Field 11";
            Counter_G := 0;
            if LotLine1_GT."Field 11" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 11");
            LotQty_G[11] := Counter_G;
            LotSize_G[12] := LotLine_GT."Field 12";
            Counter_G := 0;
            if LotLine1_GT."Field 12" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 12");
            LotQty_G[12] := Counter_G;
            LotSize_G[13] := LotLine_GT."Field 13";
            Counter_G := 0;
            if LotLine1_GT."Field 13" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 13");
            LotQty_G[13] := Counter_G;
            LotSize_G[14] := LotLine_GT."Field 14";
            Counter_G := 0;
            if LotLine1_GT."Field 14" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 14");
            LotQty_G[14] := Counter_G;
            LotSize_G[15] := LotLine_GT."Field 15";
            Counter_G := 0;
            if LotLine1_GT."Field 15" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 15");
            LotQty_G[15] := Counter_G;
            LotSize_G[16] := LotLine_GT."Field 16";
            Counter_G := 0;
            if LotLine1_GT."Field 16" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 16");
            LotQty_G[16] := Counter_G;
            LotSize_G[17] := LotLine_GT."Field 17";
            Counter_G := 0;
            if LotLine1_GT."Field 17" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 17");
            LotQty_G[17] := Counter_G;
            // ...beterna CLI 06.09.19

            LotSize_G[18] := LotLine_GT."Field 18";
            Counter_G := 0;
            if LotLine1_GT."Field 18" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 18");
            LotQty_G[18] := Counter_G;
            LotSize_G[19] := LotLine_GT."Field 19";
            Counter_G := 0;
            if LotLine1_GT."Field 19" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 19");
            LotQty_G[19] := Counter_G;
            LotSize_G[20] := LotLine_GT."Field 20";
            Counter_G := 0;
            if LotLine1_GT."Field 20" <> '' then
                Evaluate(Counter_G, LotLine1_GT."Field 20");
            LotQty_G[20] := Counter_G;
            // beterna CLI 19.05.20 #1405...
            LotSize_G[21] := LotLine_GT."Field 21";
            Counter_G := 0;
            IF LotLine1_GT."Field 21" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 21");
            LotQty_G[21] := Counter_G;
            LotSize_G[22] := LotLine_GT."Field 22";
            Counter_G := 0;
            IF LotLine1_GT."Field 22" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 22");
            LotQty_G[22] := Counter_G;
            LotSize_G[23] := LotLine_GT."Field 23";
            Counter_G := 0;
            IF LotLine1_GT."Field 23" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 23");
            LotQty_G[23] := Counter_G;
            LotSize_G[24] := LotLine_GT."Field 24";
            Counter_G := 0;
            IF LotLine1_GT."Field 24" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 24");
            LotQty_G[25] := Counter_G;
            LotSize_G[26] := LotLine_GT."Field 26";
            Counter_G := 0;
            IF LotLine1_GT."Field 26" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 26");
            LotQty_G[26] := Counter_G;
            LotSize_G[27] := LotLine_GT."Field 27";
            Counter_G := 0;
            IF LotLine1_GT."Field 27" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 27");
            LotQty_G[27] := Counter_G;
            LotSize_G[28] := LotLine_GT."Field 28";
            Counter_G := 0;
            IF LotLine1_GT."Field 28" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 28");
            LotQty_G[28] := Counter_G;
            LotSize_G[29] := LotLine_GT."Field 29";
            Counter_G := 0;
            IF LotLine1_GT."Field 29" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 29");
            LotQty_G[29] := Counter_G;
            LotSize_G[30] := LotLine_GT."Field 30";
            Counter_G := 0;
            IF LotLine1_GT."Field 30" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 30");
            LotQty_G[30] := Counter_G;
            LotSize_G[31] := LotLine_GT."Field 31";
            Counter_G := 0;
            IF LotLine1_GT."Field 31" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 31");
            LotQty_G[31] := Counter_G;
            LotSize_G[32] := LotLine_GT."Field 32";
            Counter_G := 0;
            IF LotLine1_GT."Field 32" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 32");
            LotQty_G[32] := Counter_G;
            LotSize_G[33] := LotLine_GT."Field 33";
            Counter_G := 0;
            IF LotLine1_GT."Field 33" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 33");
            LotQty_G[33] := Counter_G;
            LotSize_G[34] := LotLine_GT."Field 34";
            Counter_G := 0;
            IF LotLine1_GT."Field 34" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 34");
            LotQty_G[34] := Counter_G;
            LotSize_G[35] := LotLine_GT."Field 35";
            Counter_G := 0;
            IF LotLine1_GT."Field 35" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 35");
            LotQty_G[35] := Counter_G;
            LotSize_G[36] := LotLine_GT."Field 36";
            Counter_G := 0;
            IF LotLine1_GT."Field 36" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 36");
            LotQty_G[36] := Counter_G;
            LotSize_G[37] := LotLine_GT."Field 37";
            Counter_G := 0;
            IF LotLine1_GT."Field 37" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 37");
            LotQty_G[37] := Counter_G;
            LotSize_G[38] := LotLine_GT."Field 38";
            Counter_G := 0;
            IF LotLine1_GT."Field 38" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 38");
            LotQty_G[38] := Counter_G;
            LotSize_G[39] := LotLine_GT."Field 39";
            Counter_G := 0;
            IF LotLine1_GT."Field 39" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 39");
            LotQty_G[39] := Counter_G;
            LotSize_G[40] := LotLine_GT."Field 40";
            Counter_G := 0;
            IF LotLine1_GT."Field 40" <> '' THEN
                EVALUATE(Counter_G, LotLine1_GT."Field 40");
            LotQty_G[40] := Counter_G;
            // ...beterna CLI 19.05.20
        end;
    end;

    [Scope('OnPrem')]
    procedure GetSize(SizeRun_P: Code[10]; Colour_P: Code[35])
    begin
        // BEDAV USC 29.10.15 Colour_P Code 10=>Code35
        NOSPropLine_GT.SetRange("Document No.", "Document No.");
        NOSPropLine_GT.SetRange("Item No.", "Item No.");
        NOSPropLine_GT.SetRange("Size Run", SizeRun_P);
        NOSPropLine_GT.SetRange(Colour, Colour_P);
        NOSPropLine_GT.SetRange("Line Type", NOSPropLine_GT."Line Type"::Size);
        if NOSPropLine_GT.Find('-') then begin
            Size_G[1] := NOSPropLine_GT."Field 1";
            Size_G[2] := NOSPropLine_GT."Field 2";
            Size_G[3] := NOSPropLine_GT."Field 3";
            Size_G[4] := NOSPropLine_GT."Field 4";
            Size_G[5] := NOSPropLine_GT."Field 5";
            Size_G[6] := NOSPropLine_GT."Field 6";
            Size_G[7] := NOSPropLine_GT."Field 7";
            Size_G[8] := NOSPropLine_GT."Field 8";
            Size_G[9] := NOSPropLine_GT."Field 9";
            Size_G[10] := NOSPropLine_GT."Field 10";
            Size_G[11] := NOSPropLine_GT."Field 11";
            Size_G[12] := NOSPropLine_GT."Field 12";
            Size_G[13] := NOSPropLine_GT."Field 13";
            Size_G[14] := NOSPropLine_GT."Field 14";
            Size_G[15] := NOSPropLine_GT."Field 15";
            Size_G[16] := NOSPropLine_GT."Field 16";
            Size_G[17] := NOSPropLine_GT."Field 17";
            Size_G[18] := NOSPropLine_GT."Field 18";
            Size_G[19] := NOSPropLine_GT."Field 19";
            Size_G[20] := NOSPropLine_GT."Field 20";
            // beterna CLI 19.05.20 #1405...
            Size_G[21] := NOSPropLine_GT."Field 21";
            Size_G[22] := NOSPropLine_GT."Field 22";
            Size_G[23] := NOSPropLine_GT."Field 23";
            Size_G[24] := NOSPropLine_GT."Field 24";
            Size_G[25] := NOSPropLine_GT."Field 25";
            Size_G[26] := NOSPropLine_GT."Field 26";
            Size_G[27] := NOSPropLine_GT."Field 27";
            Size_G[28] := NOSPropLine_GT."Field 28";
            Size_G[29] := NOSPropLine_GT."Field 29";
            Size_G[30] := NOSPropLine_GT."Field 30";
            Size_G[31] := NOSPropLine_GT."Field 31";
            Size_G[32] := NOSPropLine_GT."Field 32";
            Size_G[33] := NOSPropLine_GT."Field 33";
            Size_G[34] := NOSPropLine_GT."Field 34";
            Size_G[35] := NOSPropLine_GT."Field 35";
            Size_G[36] := NOSPropLine_GT."Field 36";
            Size_G[37] := NOSPropLine_GT."Field 37";
            Size_G[38] := NOSPropLine_GT."Field 38";
            Size_G[39] := NOSPropLine_GT."Field 39";
            Size_G[40] := NOSPropLine_GT."Field 40";
            // ...beterna CLI 19.05.20
        end;
    end;

    [Scope('OnPrem')]
    procedure InsertSizeLine(LineNo_P: Integer)
    var
        LineNo1_L: Integer;
    begin
        NOSPropLine_GT.SetRange("Document No.", "Document No.");
        NOSPropLine_GT.SetRange("Item No.", "Item No.");
        NOSPropLine_GT.SetRange("Line No.", LineNo_P);
        NOSPropLine_GT.SetRange("Line Type", NOSPropLine_GT."Line Type"::Size);
        if NOSPropLine_GT.Find('-') then begin
            LineNo1_L := "Line No.";
            Rec := NOSPropLine_GT;
            "Lot Code" := '';
            "Line No." := LineNo1_L + 10000;
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateSum(var LotLine_PT: Record "BET FN NOS Proposal Line")
    var
        S_L: Decimal;
    begin
        LotLine_PT."Total Quantity" := 0;
        if Evaluate(S_L, LotLine_PT."Field 1") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 2") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 3") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 4") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 5") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 6") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 7") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 8") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 9") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 10") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 11") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 12") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 13") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 14") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 15") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 16") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 17") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 18") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 19") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        if Evaluate(S_L, LotLine_PT."Field 20") then
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        // beterna CLI 19.05.20 #1405...
        IF EVALUATE(S_L, LotLine_PT."Field 21") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 22") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 23") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 24") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 25") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 26") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 27") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 28") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 29") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 30") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 31") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 32") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 33") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 34") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 35") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 36") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 37") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 38") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 39") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        IF EVALUATE(S_L, LotLine_PT."Field 40") THEN
            LotLine_PT."Total Quantity" := LotLine_PT."Total Quantity" + S_L;
        // ...beterna CLI 19.05.20
        LotLine_PT.Validate("Total Quantity");
    end;

    local procedure GetSalesPrice(var LotLine: Record "BET FN NOS Proposal Line")
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            GetSalesPricev16(LotLine)
        else
            GetSalesPricev15(LotLine)
    end;

    local procedure GetSalesPricev15(var LotLine_PT: Record "BET FN NOS Proposal Line")
    var
        SalesPrice_LT: Record "Sales Price";
    begin
        SalesPrice_LT.SetRange(SalesPrice_LT."Item No.", LotLine_PT."Item No.");
        SalesPrice_LT.SetRange(SalesPrice_LT."Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SetRange(SalesPrice_LT."Sales Code", LotLine_PT."Price Group");
        SalesPrice_LT.SetFilter(SalesPrice_LT."Starting Date", '<=%1', LotLine_PT."Start Date");
        SalesPrice_LT.SetFilter(SalesPrice_LT."Ending Date", '<=%1', LotLine_PT."Start Date");
        if SalesPrice_LT.Find('+') then
            LotLine_PT."Unit Price" := SalesPrice_LT."Unit Price"
        else begin
            SalesPrice_LT.SetRange(SalesPrice_LT."Starting Date");
            SalesPrice_LT.SetRange(SalesPrice_LT."Ending Date");
            if SalesPrice_LT.Find('+') then
                LotLine_PT."Unit Price" := SalesPrice_LT."Unit Price";
        end;
    end;

    local procedure GetSalesPricev16(var LotLine_PT: Record "BET FN NOS Proposal Line")
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", LotLine_PT."Item No.");
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", LotLine_PT."Price Group");
        PriceListLine.SetFilter(PriceListLine."Starting Date", '<=%1', LotLine_PT."Start Date");
        PriceListLine.SetFilter(PriceListLine."Ending Date", '<=%1', LotLine_PT."Start Date");
        if PriceListLine.Find('+') then
            LotLine_PT."Unit Price" := PriceListLine."Unit Price"
        else begin
            PriceListLine.SetRange(PriceListLine."Starting Date");
            PriceListLine.SetRange(PriceListLine."Ending Date");
            if PriceListLine.Find('+') then
                LotLine_PT."Unit Price" := PriceListLine."Unit Price";
        end;
    end;
}

