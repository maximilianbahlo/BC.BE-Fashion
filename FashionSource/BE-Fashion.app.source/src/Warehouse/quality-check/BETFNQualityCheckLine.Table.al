/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407591 "BET FN Quality Check Line"
{

    Caption = 'Quality Check Line';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Quality Check Header" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Quality Check Header";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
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
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
            trigger OnValidate()
            var
                BETFNColoursAssigned: Record "BET FN Colours Assigned";
                ItemVariant: Record "Item Variant";
            begin
                if ItemVariant.Get("Item No.", "Variant Code") then begin
                    "Size Run" := ItemVariant."BET FN Size Run";
                    Colour := ItemVariant."BET FN Colour";
                    Size := ItemVariant."BET FN Size";

                    if BETFNColoursAssigned.Get("Item No.", Colour) then
                        "Colour Picture" := BETFNColoursAssigned.Picture;
                end;
            end;
        }
        field(7; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(8; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(9; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(10; Released; Boolean)
        {
            Caption = 'Released';
        }
        field(11; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the Quantity.';
        }
        field(12; "Order No."; Code[20])
        {
            Caption = 'Purchase Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
        }
        field(13; "QM Location Code"; Code[10])
        {
            Caption = 'QM Location Code';
            TableRelation = Location;
        }
        field(14; "Post Neg. Adjustment"; Boolean)
        {
            Caption = 'Post Neg. Adjustment';
            ToolTip = 'Specifies if a negative adjustment will be posted.';
            trigger OnValidate()
            begin
                CheckFinished(Rec);
                TestField("Neg. Adjustment Posted", false);
            end;
        }
        field(15; "Qty. Neg. Adjustment"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. Neg. Adjustment';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the quantity for a negative adjustment.';
            trigger OnValidate()
            var
                NegativeQuantityErr: Label ' The Quantity for the negative Adjustment is higher than the Location Quantity.';
            begin
                CheckFinished(Rec);

                TestField("Neg. Adjustment Posted", false);

                if "Qty. Neg. Adjustment" > Quantity + xRec."Qty. Neg. Adjustment" then
                    Error(NegativeQuantityErr);
                if "Qty. Neg. Adjustment" <> 0 then
                    Validate("Post Neg. Adjustment", true)
                else
                    Validate("Post Neg. Adjustment", false);
                //STATT:TestField("Post Neg. Adjustment");

                if "Qty. Neg. Adjustment" <> xRec."Qty. Neg. Adjustment" then
                    Quantity := Quantity + (xRec."Qty. Neg. Adjustment" - "Qty. Neg. Adjustment");
            end;
        }
        field(16; "Neg. Adjustment Posted"; Boolean)
        {
            Caption = 'Neg. Adjustment Posted';
            ToolTip = 'Specifies if a negative adjustment was posted.';
        }
        field(17; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(18; "Neg. Adjmt. Posting Date"; Date)
        {
            Caption = 'Neg. Adjmt. Posting Date';
        }
        field(19; "Release Date"; Date)
        {
            Caption = 'Release Date';
        }
        field(20; "Quality Check Type"; Code[20])
        {
            Caption = 'Quality Check Type';
            TableRelation = "BET FN Quality Check Type";
            ToolTip = 'Specifies the Quality Check Type.';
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
            Caption = 'Short Comment';
            ToolTip = 'Specifies the Short Comment.';
            trigger OnValidate()
            begin
                CheckFinished(Rec);
            end;
        }
        field(31; "Qty. Received"; Decimal)
        {
            Caption = 'Qty. Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the received quantity.';
            trigger OnValidate()
            begin
                CalcSingleQuantity(Rec);
            end;
        }
        field(33; "Unit Of Measure Code"; Code[10])
        {
            Caption = 'Unit Of Measure Code';
            Editable = false;
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(34; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Editable = false;
        }
        field(35; "Whse Receipt Line No."; Integer)
        {
            Caption = 'Whse Receipt Line No.';
            Editable = false;
        }
        field(36; "Posted Whse. Receipt No."; Code[20])
        {
            Caption = 'Posted Whse. Receipt No.';
            Editable = false;
        }
        field(37; "Posted Whse Receipt Line No."; Integer)
        {
            Caption = 'Posted Whse Receipt Line No.';
            Editable = false;
        }
        field(90; "Return Putaway Created"; Boolean)
        {
            Caption = 'Return Putaway Created';
        }
        field(91; "Return Putaway Creation Date"; Date)
        {
            Caption = 'Return Putaway Creation Date';
        }
        field(92; "Return Putaway Created By"; Code[50])
        {
            Caption = 'Return Putaway Created By';
        }
        field(94; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(95; "Neg. Adj. Reason Code"; Code[10])
        {
            Caption = 'Neg. Adj. Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code for posting a negative adjustment.';
            trigger OnValidate()
            begin
                TestField("Post Neg. Adjustment");
            end;
        }
        field(96; "Neg. Adj. Reason Descr."; Text[100])
        {

            CalcFormula = lookup("Reason Code".Description where(Code = field("Neg. Adj. Reason Code")));
            Caption = 'Neg. Adj. Reason Descr.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reason Code Description.';
        }
        field(97; "Release Time"; Time)
        {
            Caption = 'Release Time';
        }
        field(98; "Released By User"; Code[50])
        {
            Caption = 'Released By User';
        }
        field(100; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(102; "Colour Text"; Text[60])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(105; "Comments Exists"; Boolean)
        {

            CalcFormula = exist("BET FN Quality Check Cmt Ln" where("No." = field("Document No."),
                                                                    "Document Line No." = field("Line No.")));
            Caption = 'Comments Exists';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies if comments exist.';
        }
        field(106; "Release Reason"; Code[10])
        {
            Caption = 'Release Reason';
            TableRelation = "Reason Code";
        }
        field(107; "Qty. To Pick from HRL"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. To Pick from HRL';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            var
                ReleaseNotAllowedErr: Label 'Relase not possible.\\Not all check results have been approved.\Please check the results again.';
            begin
                CheckFinished(Rec);
                TestField("Return Putaway Created", false);

                if "Qty. To Pick from HRL" > ("Qty. Received" - Quantity) then
                    Error(ReleaseNotAllowedErr);
            end;
        }
        field(108; "Net Weight in kg"; Decimal)
        {
            BlankZero = true;
            Caption = 'Net Weight in kg';
            DecimalPlaces = 3 : 3;
            Editable = false;
            ToolTip = 'Specifies the Net Weight in kg.';
        }
        field(109; "Gross Weight in kg"; Decimal)
        {
            BlankZero = true;
            Caption = 'Gross Weight in kg';
            DecimalPlaces = 3 : 3;
            Editable = false;
            ToolTip = 'Specifies the Gross Weight in kg.';
        }
        field(110; "Release Reason Text"; Text[100])
        {

            CalcFormula = lookup("Reason Code".Description where(Code = field("Release Reason")));
            Caption = 'Release Reason Text';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "Direct Transfer To Target Loc."; Boolean)
        {
            Caption = 'Direct Transfer To Target Loc.';
        }
        field(112; "Block Date"; Date)
        {
            Caption = 'Block Date';
        }
        field(113; "Block Time"; Time)
        {
            Caption = 'Block Time';
        }
        field(114; "Blocked by User"; Code[50])
        {
            Caption = 'Blocked by User';
        }
        field(120; "Colour Picture"; Media)
        {
            Caption = 'Colour Picture';
        }
        field(130; "No. of Check Lines"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Line Crit" where("Source Type" = const(5407591),
                                                                       "Source No." = field("Document No."),
                                                                       "Source Line No." = field("Line No.")));
            Caption = 'No. of Check Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Check Lines.';
        }
        field(131; "No. of Lines to Check"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Line Crit" where("Source Type" = const(5407591),
                                                                       "Source No." = field("Document No."),
                                                                       "Source Line No." = field("Line No."),
                                                                       Checked = const(false)));
            Caption = 'No. of Lines to Check';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Lines to Check.';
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

