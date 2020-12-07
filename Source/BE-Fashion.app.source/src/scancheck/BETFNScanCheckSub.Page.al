/// <summary>
/// [scancheck]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [scancheck]
/// </summary>
page 5407683 "BET FN Scan Check Sub"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Scan Check Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Indentation;
                IndentationControls = "Item No.", "Item Description";
                ShowAsTree = true;
                field("Item No."; "Item No.")
                {
                    Tooltip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Item Description"; "Item Description")
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Variant Code"; "Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Tooltip = 'Specifies the value of the Colour field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Size Run"; "Size Run")
                {
                    Tooltip = 'Specifies the value of the Size Run field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field(Size; Size)
                {
                    Tooltip = 'Specifies the value of the Size field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Qty. Expected"; "Qty. Expected")
                {
                    Tooltip = 'Specifies the value of the Qty. Expected field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Recorded"; "Qty. Recorded")
                {
                    Tooltip = 'Specifies the value of the Qty. Recorded field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Difference"; "Qty. Difference")
                {
                    Tooltip = 'Specifies the value of the Qty. Difference field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Has Difference"; "Has Difference")
                {
                    Tooltip = 'Specifies the value of the Has Difference field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Serial No."; "Serial No.")
                {
                    Tooltip = 'Specifies the value of the Serial No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Tooltip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Tooltip = 'Specifies the value of the EAN-Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field(Comment; Comment)
                {
                    Tooltip = 'Specifies the value of the Comment field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Line Type"; "Line Type")
                {
                    Tooltip = 'Specifies the value of the Line Type field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Location Code"; "Location Code")
                {
                    Tooltip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("New Location Code"; "New Location Code")
                {
                    Tooltip = 'Specifies the value of the New Location Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(FilterItem)
            {
                ApplicationArea = All;
                Caption = 'Artikelsummen';
                Tooltip = 'Artikelsummen';
                Visible = SumItem_G;

                trigger OnAction()
                begin
                    FilterLines(1, true);
                end;
            }
            action(FilterColour)
            {
                ApplicationArea = All;
                Caption = 'Farbsummen';
                Tooltip = 'Farbsummen';
                Visible = SumColour_G;

                trigger OnAction()
                begin
                    FilterLines(2, true);
                end;
            }
            action(FilterVariant)
            {
                ApplicationArea = All;
                Caption = 'Variantensumme';
                Tooltip = 'Variantensumme';
                Visible = SumVariant_G;

                trigger OnAction()
                begin
                    FilterLines(3, true);
                end;
            }
            action(FilterIdent)
            {
                ApplicationArea = All;
                Caption = 'SKU';
                Tooltip = 'SKU';
                Visible = ShowTree_G;

                trigger OnAction()
                begin
                    FilterLines(4, true);
                end;
            }
            action(FilterTree)
            {
                ApplicationArea = All;
                Caption = 'Baumansicht';
                Tooltip = 'Baumansicht';
                Visible = ShowTree_G;

                trigger OnAction()
                begin
                    FilterLines(0, true);
                end;
            }
            action(ShowOnlyDifference)
            {
                ApplicationArea = All;
                Caption = 'Show only differences';
                Tooltip = 'Show only differences';
                Visible = ShowDifferenceFct_G;

                trigger OnAction()
                begin
                    FilterDifferences(true);
                end;
            }
            action(ShowAll)
            {
                ApplicationArea = All;
                Caption = 'Show all';
                Tooltip = 'Show all';
                Visible = ShowAllFct_G;

                trigger OnAction()
                begin
                    FilterDifferences(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetStyle;
    end;

    var
        SumItem_G: Boolean;
        SumColour_G: Boolean;
        SumVariant_G: Boolean;
        ShowTree_G: Boolean;
        StyleQtyField_G: Text;
        StyleNormalField_G: Text;
        LineView_G: Option Tree,Item,Colour,Variant,SKU;
        ShowDifferenceFct_G: Boolean;
        ShowAllFct_G: Boolean;

    local procedure FilterLines(LineType_P: Option Tree,Item,Colour,Variant,SKU; Update_P: Boolean)
    begin
        FilterGroup(2);
        case LineType_P of
            LineType_P::Tree:
                SetRange("Line Type");
            LineType_P::Item:
                SetRange("Line Type", "Line Type"::Item);
            LineType_P::Colour:
                SetRange("Line Type", "Line Type"::Colour);
            LineType_P::Variant:
                SetRange("Line Type", "Line Type"::Variant);
            LineType_P::SKU:
                SetRange("Line Type", "Line Type"::SKU);
        end;
        FilterGroup(0);
        LineView_G := LineType_P;
        if Update_P then
            CurrPage.Update;
    end;

    local procedure FilterDifferences(FilterDifference_P: Boolean)
    begin
        FilterGroup(2);
        if FilterDifference_P then
            SetRange("Has Difference", true)
        else
            SetRange("Has Difference");
        FilterGroup(0);
        ShowDifferenceFct_G := not FilterDifference_P;
        ShowAllFct_G := FilterDifference_P;
        CurrPage.Update;
    end;

    local procedure SetVisibility(SourceType_P: Integer)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        SumItem_G := false;
        SumColour_G := false;
        SumVariant_G := false;
        if ScanCheckSourceTable_LT.Get(SourceType_P) then begin
            SumItem_G := ScanCheckSourceTable_LT."Scan Check Sum Item";
            SumColour_G := ScanCheckSourceTable_LT."Scan Check Sum Item Colour";
            SumVariant_G := ScanCheckSourceTable_LT."Scan Check Sum Item Variant";
        end;
        ShowTree_G := SumItem_G or SumColour_G or SumVariant_G;
    end;

    procedure UpdateSubFilter(SourceType_P: Integer)
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        if ScanCheckSourceTable_LT.Get(SourceType_P) then
            FilterLines(ScanCheckSourceTable_LT."Default View", false);

        SetVisibility(SourceType_P);
        ShowDifferenceFct_G := true;
        ShowAllFct_G := false;
        CurrPage.Update;
    end;

    procedure UpdateSubPage()
    begin
        CurrPage.Update;
    end;

    local procedure GetStyle()
    begin
        //Mengenfelder
        case true of
            "Qty. Difference" > 0:
                StyleQtyField_G := 'StrongAccent';
            "Qty. Difference" = 0:
                StyleQtyField_G := 'Favorable';
            "Qty. Difference" < 0:
                StyleQtyField_G := 'Attention'
        end;

        //Restliche Felder
        if LineView_G <> LineView_G::Tree then
            StyleNormalField_G := 'Standard'
        else begin
            case "Line Type" of
                "Line Type"::Item:
                    StyleNormalField_G := 'StrongAccent';
                "Line Type"::Colour:
                    StyleNormalField_G := 'StandardAccent';
                "Line Type"::Variant:
                    StyleNormalField_G := 'StandardAccent';
                "Line Type"::SKU:
                    StyleNormalField_G := 'Standard';
            end;
        end;
    end;
}

