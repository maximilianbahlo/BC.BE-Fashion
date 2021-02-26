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
                IndentationColumn = Rec.Indentation;
                IndentationControls = "Item No.", "Item Description";
                ShowAsTree = true;
                field("Item No."; Rec."Item No.")
                {
                    Tooltip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Tooltip = 'Specifies the value of the Colour field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Tooltip = 'Specifies the value of the Size Run field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field(Size; Rec.Size)
                {
                    Tooltip = 'Specifies the value of the Size field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Qty. Expected"; Rec."Qty. Expected")
                {
                    Tooltip = 'Specifies the value of the Qty. Expected field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Recorded"; Rec."Qty. Recorded")
                {
                    Tooltip = 'Specifies the value of the Qty. Recorded field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Difference"; Rec."Qty. Difference")
                {
                    Tooltip = 'Specifies the value of the Qty. Difference field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Has Difference"; Rec."Has Difference")
                {
                    Tooltip = 'Specifies the value of the Has Difference field.';
                    ApplicationArea = All;
                    StyleExpr = StyleQtyField_G;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Tooltip = 'Specifies the value of the Serial No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Tooltip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Tooltip = 'Specifies the value of the EAN-Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field(Comment; Rec.Comment)
                {
                    Tooltip = 'Specifies the value of the Comment field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Tooltip = 'Specifies the value of the Line Type field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Tooltip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("New Location Code"; Rec."New Location Code")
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
                Image = Filter;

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
                Image = Filter;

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
                Image = Filter;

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
                Image = Filter;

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
                Image = Filter;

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
                Image = ShowSelected;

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
                Image = FilterLines;

                trigger OnAction()
                begin
                    FilterDifferences(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetStyle();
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
        Rec.FilterGroup(2);
        case LineType_P of
            LineType_P::Tree:
                Rec.SetRange("Line Type");
            LineType_P::Item:
                Rec.SetRange("Line Type", Rec."Line Type"::Item);
            LineType_P::Colour:
                Rec.SetRange("Line Type", Rec."Line Type"::Colour);
            LineType_P::Variant:
                Rec.SetRange("Line Type", Rec."Line Type"::Variant);
            LineType_P::SKU:
                Rec.SetRange("Line Type", Rec."Line Type"::SKU);
        end;
        Rec.FilterGroup(0);
        LineView_G := LineType_P;
        if Update_P then
            CurrPage.Update();
    end;

    local procedure FilterDifferences(FilterDifference_P: Boolean)
    begin
        Rec.FilterGroup(2);
        if FilterDifference_P then
            Rec.SetRange("Has Difference", true)
        else
            Rec.SetRange("Has Difference");
        Rec.FilterGroup(0);
        ShowDifferenceFct_G := not FilterDifference_P;
        ShowAllFct_G := FilterDifference_P;
        CurrPage.Update();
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
        CurrPage.Update();
    end;

    procedure UpdateSubPage()
    begin
        CurrPage.Update();
    end;

    local procedure GetStyle()
    begin
        //Mengenfelder
        case true of
            Rec."Qty. Difference" > 0:
                StyleQtyField_G := 'StrongAccent';
            Rec."Qty. Difference" = 0:
                StyleQtyField_G := 'Favorable';
            Rec."Qty. Difference" < 0:
                StyleQtyField_G := 'Attention'
        end;

        //Restliche Felder
        if LineView_G <> LineView_G::Tree then
            StyleNormalField_G := 'Standard'
        else begin
            case Rec."Line Type" of
                Rec."Line Type"::Item:
                    StyleNormalField_G := 'StrongAccent';
                Rec."Line Type"::Colour:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Line Type"::Variant:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Line Type"::SKU:
                    StyleNormalField_G := 'Standard';
            end;
        end;
    end;
}

