/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407591 "BET FN Quality Check Line"
{
    // BEDAV SF 26.07.16 #725
    // BEDAV DAN 21.10.16 #766 Item Description von 30 auf 50 geändert

    Caption = 'Quality Check Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "BET FN Quality Check Header";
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
            var
                Item_LT: Record Item;
            begin
                if ("Item No." <> xRec."Item No.") and ("Item No." <> '') then begin
                    Item_LT.Get("Item No.");
                    "Net Weight in kg" := Item_LT."Net Weight";
                    "Gross Weight in kg" := Item_LT."Gross Weight";
                end;
            end;
        }
        field(4; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));

            trigger OnValidate()
            var
                ItemVariant_LT: Record "Item Variant";
                ColoursAssigned_LT: Record "BET FN Colours Assigned";
            begin
                if ItemVariant_LT.Get("Item No.", "Variant Code") then begin
                    "Size Run" := ItemVariant_LT."BET FN Size Run";
                    Colour := ItemVariant_LT."BET FN Colour";
                    Size := ItemVariant_LT."BET FN Size";

                    if ColoursAssigned_LT.Get("Item No.", Colour) then begin
                        ColoursAssigned_LT.CalcFields(Picture);
                        "Colour Blob" := ColoursAssigned_LT.Picture;
                    end;
                end;
            end;
        }
        field(7; Colour; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(8; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(9; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(10; Released; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Released';
        }
        field(11; Quantity; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(12; "Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(13; "QM Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'QM Location Code';
            TableRelation = Location;
        }
        field(14; "Post Neg. Adjustment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Post Neg. Adjustment';

            trigger OnValidate()
            begin
                CheckFinished(Rec);
                TestField("Neg. Adjustment Posted", false);
            end;
        }
        field(15; "Qty. Neg. Adjustment"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. Neg. Adjustment';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            var
                NegativeQuantityErr: Label ' The Quantity for the negative Adjustment is higher than the Location Quantity.';
            begin
                CheckFinished(Rec);

                TestField("Neg. Adjustment Posted", false);

                if "Qty. Neg. Adjustment" > Quantity then
                    Error(NegativeQuantityErr);

                //BEDAV SF 26.07.16...
                if "Qty. Neg. Adjustment" <> 0 then
                    Validate("Post Neg. Adjustment", true)
                else
                    Validate("Post Neg. Adjustment", false);
                //...BEDAV SF 26.07.16
                //STATT:TestField("Post Neg. Adjustment");

                if "Qty. Neg. Adjustment" <> xRec."Qty. Neg. Adjustment" then
                    Quantity := Quantity + (xRec."Qty. Neg. Adjustment" - "Qty. Neg. Adjustment");
            end;
        }
        field(16; "Neg. Adjustment Posted"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Neg. Adjustment Posted';
        }
        field(17; Blocked; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked';
        }
        field(18; "Neg. Adjmt. Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Neg. Adjmt. Posting Date';
        }
        field(19; "Release Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Date';
        }
        field(20; "Quality Check Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Quality Check Type';
            TableRelation = "BET FN Quality Check Type";

            trigger OnValidate()
            var
                WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
            begin
                CheckFinished(Rec);
                if xRec."Quality Check Type" <> "Quality Check Type" then
                    if "Quality Check Type" <> '' then begin
                        WhseReceiptQualityMgt_LC.CreateCheckLines(Rec, 1); //erst löschen
                        WhseReceiptQualityMgt_LC.CreateCheckLines(Rec, 0); //dann einfügen
                    end else
                        WhseReceiptQualityMgt_LC.CreateCheckLines(Rec, 1);

                if ("Quality Check Type" <> xRec."Quality Check Type") and ("Quality Check Type" = '') then
                    TestField("Neg. Adjustment Posted", false);
            end;
        }
        field(30; "Short Comment"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Short Comment';

            trigger OnValidate()
            begin
                CheckFinished(Rec);
            end;
        }
        field(31; "Qty. Received"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Received';
            DecimalPlaces = 0 : 5;
            Editable = false;

            trigger OnValidate()
            begin
                CalcSingleQuantity(Rec);
            end;
        }
        field(33; "Unit Of Measure Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(34; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Editable = false;
        }
        field(35; "Whse Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse Receipt Line No.';
            Editable = false;
        }
        field(36; "Posted Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whse. Receipt No.';
            Editable = false;
        }
        field(37; "Posted Whse Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whse Receipt Line No.';
            Editable = false;
        }
        field(90; "Return Putaway Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Putaway Created';
        }
        field(91; "Return Putaway Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Return Putaway Creation Date';
        }
        field(92; "Return Putaway Created By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Putaway Created By';
        }
        field(94; "Global Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(95; "Neg. Adj. Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Neg. Adj. Reason Code';
            TableRelation = "Reason Code";

            trigger OnValidate()
            begin
                TestField("Post Neg. Adjustment");
            end;
        }
        field(96; "Neg. Adj. Reason Descr."; Text[100])
        {

            CalcFormula = Lookup("Reason Code".Description WHERE(Code = FIELD("Neg. Adj. Reason Code")));
            Caption = 'Neg. Adj. Reason Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(97; "Release Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Time';
        }
        field(98; "Released By User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Released By User';
        }
        field(100; "Item Description"; Text[100])
        {

            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Colour Text"; Text[60])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Comments Exists"; Boolean)
        {

            CalcFormula = Exist("BET FN Quality Check Cmt Ln" WHERE("No." = FIELD("Document No."),
                                                                    "Document Line No." = FIELD("Line No.")));
            Caption = 'Comments Exists';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Release Reason"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Release Reason';
            TableRelation = "Reason Code";
        }
        field(107; "Qty. To Pick from HRL"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Qty. To Pick from HRL';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            var
                ReleaseNotAllowedErr: Label 'Freigabe nicht möglich.\\Es sind nicht alle Prüfungsergebnisse genehmigt worden.\Bitte prüfen Sie nochmals die Ergebnisse.';
            begin
                CheckFinished(Rec);
                TestField("Return Putaway Created", false);

                if "Qty. To Pick from HRL" > ("Qty. Received" - Quantity) then
                    Error(ReleaseNotAllowedErr);
            end;
        }
        field(108; "Net Weight in kg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Net Weight in kg';
            DecimalPlaces = 3 : 3;
            Editable = false;
        }
        field(109; "Gross Weight in kg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Gross Weight in kg';
            DecimalPlaces = 3 : 3;
            Editable = false;
        }
        field(110; "Release Reason Text"; Text[100])
        {

            CalcFormula = Lookup("Reason Code".Description WHERE(Code = FIELD("Release Reason")));
            Caption = 'Release Reason Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "Direct Transfer To Target Loc."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Transfer To Target Loc.';
        }
        field(112; "Block Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Date';
        }
        field(113; "Block Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Time';
        }
        field(114; "Blocked by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Blocked by User';
        }
        field(120; "Colour Blob"; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Blob';
            SubType = Bitmap;
        }
        field(130; "No. of Check Lines"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Line Crit" WHERE("Source Type" = CONST(5407591),
                                                                       "Source No." = FIELD("Document No."),
                                                                       "Source Line No." = FIELD("Line No.")));
            Caption = 'No. of Check Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(131; "No. of Lines to Check"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Line Crit" WHERE("Source Type" = CONST(5407591),
                                                                       "Source No." = FIELD("Document No."),
                                                                       "Source Line No." = FIELD("Line No."),
                                                                       Checked = CONST(false)));
            Caption = 'No. of Lines to Check';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure CheckFinished(QualityCheckLine_PT: Record "BET FN Quality Check Line")
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
    begin
        TestField(Released, false); //Nach Freigabe, keine weiteren Tests mehr

        QualityCheckHeader_LT.Get("Document No.");
        QualityCheckHeader_LT.TestField(Finished, false);
    end;

    local procedure CalcSingleQuantity(var QualityCheckLine_PT: Record "BET FN Quality Check Line")
    begin
        QualityCheckLine_PT."Qty. Received" := QualityCheckLine_PT."Qty. Received";
    end;
}

