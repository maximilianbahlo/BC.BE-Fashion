/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138659 "BET FN Planning View Subpage"
{
    // BEDAV ASH 160107 : Umsatzanteile

    Caption = 'Total View';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Planning View";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("View Entry No."; Rec."View Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the View Entry No.';
                    Visible = false;
                }
                field("Planning Document No."; Rec."Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                    Visible = false;
                }
                field(Description; Rec."Description 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                    StyleExpr = ColourStyle_G;
                }
                field("Plan Sales Amount"; Rec."Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                    Caption = 'Gross Sales Amount';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = GrossSalesAmountVisible_G;
                }
                field("Plan Sales Percentage"; Rec."Plan Sales Percentage")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Percentage.';
                    Caption = 'Plan Sales Percentage';
                    Editable = false;
                    StyleExpr = ColourStyle_G;
                    Visible = PercentageVisible_G;
                }
                field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales %.';
                    Caption = 'real. Calc. %';
                    DecimalPlaces = 1 : 1;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
                field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount %.';
                    Caption = 'Discount %';
                    DecimalPlaces = 1 : 1;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
                field("Plan Sales Discount"; Rec."Plan Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount.';
                    Caption = 'Discount Amount';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = DiscountVisible_G;
                }
                field("Plan Sal. Am. incl. Discount"; Rec."Plan Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                    Caption = 'Sal. Am. incl. Discount';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = SalesInclDiscountVisible_G;
                }
                field("Plan Sales Init. Inv."; Rec."Plan Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Init. Inv.';
                    Caption = 'Sales Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = SalesInitInvVisible_G;
                }
                field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                    Caption = 'Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = SalesInitClosingVisible_G;
                }
                field("Plan Sales Inv. Change"; Rec."Plan Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Inv. Change.';
                    Caption = 'Sales Inv. Change';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
                field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                    Caption = 'Reduction Amount';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = ReductionVisible_G;
                }
                field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                    Caption = 'Sales Am. Purchase';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = SalesAmtPurchVisible_G;
                }
                field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                    Caption = 'Cost of Sales';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = CostOfSalesVisible_G;
                }
                field("Plan Cost Init. Inv."; Rec."Plan Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Init. Inv.';
                    Caption = 'Cost Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = CostInitInvVisible_G;
                }
                field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                    Caption = 'Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = CostClosingInvVisible_G;
                }
                field("Plan Cost Inv. Change"; Rec."Plan Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Inv. Change.';
                    Caption = 'Cost Inv. Change';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
                field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                    Caption = 'Cost Val. Purchase';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = CostAmtPurchVisible_G;
                }
                field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                    Caption = 'Qty. Sale';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = QtySalesVisible_G;
                }
                field("Plan Qty. Init. Inv."; Rec."Plan Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                    Caption = 'Qty. Init. Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = QtyInitInvVisible_G;
                }
                field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                    Caption = 'Qty. Closing Inv.';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = QtyClosingInvVisible_G;
                }
                field("Plan Qty. Inv. Change"; Rec."Plan Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                    Caption = 'Qty. Inv. Change';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
                field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                    Caption = 'Qty. Purchase';
                    DecimalPlaces = 0 : 0;
                    StyleExpr = ColourStyle_G;
                    Visible = QtyPurchVisible_G;
                }
                field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Purchase %.';
                    Caption = 'Calc. Purchase %';
                    DecimalPlaces = 1 : 1;
                    StyleExpr = ColourStyle_G;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        case Rec."View Entry No." of
            1:
                ColourStyle_G := 'Subordinate';     //### VJ-Werte = grau
            2:
                ColourStyle_G := 'StandardAccent';  //### Planwerte = blau
            3:
                ColourStyle_G := 'Standard';        //### Planwerte gespeichert bzw. Vorgabe = schwarz
        end;
    end;

    var
        ColourStyle_G: Text;
        GrossSalesAmountVisible_G: Boolean;
        DiscountVisible_G: Boolean;
        SalesInclDiscountVisible_G: Boolean;
        SalesInitInvVisible_G: Boolean;
        SalesInitClosingVisible_G: Boolean;
        ReductionVisible_G: Boolean;
        SalesAmtPurchVisible_G: Boolean;
        CostOfSalesVisible_G: Boolean;
        CostInitInvVisible_G: Boolean;
        CostClosingInvVisible_G: Boolean;
        CostAmtPurchVisible_G: Boolean;
        QtySalesVisible_G: Boolean;
        QtyInitInvVisible_G: Boolean;
        QtyClosingInvVisible_G: Boolean;
        QtyPurchVisible_G: Boolean;
        PercentageVisible_G: Boolean;

    [Scope('OnPrem')]
    procedure SetTempTable(var PlanView_PTT: Record "BET FN Planning View" temporary)
    begin
        Rec.Reset();
        Rec.DeleteAll();

        if PlanView_PTT.Find('-') then
            repeat
                Rec.Init();
                Rec.TransferFields(PlanView_PTT);
                Rec.Insert();
            until PlanView_PTT.Next() = 0;

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetLayout(PlanDocLevel_PT: Record "BET FN Planning Document Level"; PlanDoc_PT: Record "BET FN Planning Document")
    begin
        //### Layout von Ebene oder von Beleg übernehmen:

        if PlanDoc_PT."Use Global Layout" then begin
            //### VK-Werte:
            GrossSalesAmountVisible_G := PlanDoc_PT."Plan Sales Amount";          //### Bruttoumsatz
            DiscountVisible_G := PlanDoc_PT."Plan Sales Discount";                //### Rabatt
            SalesInclDiscountVisible_G := PlanDoc_PT."Plan Sal. Am. incl. Discount";   //### Umsatz inkl. Rabatt
                                                                                       //SalesInitInvVisible_G := PlanDoc_PT."Plan Sales Init. Inv.";          //### VK Anfangsbestand
                                                                                       //SalesInitClosingVisible_G := PlanDoc_PT."Plan Sales Closing Inv.";    //### VK Endbestand
            ReductionVisible_G := PlanDoc_PT."Plan Gross Sales Pr. Reduction";    //### Abschrift (Brutto-Preisabschrift)
            SalesAmtPurchVisible_G := PlanDoc_PT."Plan Sales Am. Purchase";       //### VK Einkaufswert (Wareneingang)

            //### EK-Werte:
            CostOfSalesVisible_G := PlanDoc_PT."Plan Cost of Sales";          //### EK Umsatz (=Wareneinsatz EK)
            CostAmtPurchVisible_G := PlanDoc_PT."Plan Cost Am. Purchase";     //### EK WE (Limit)
                                                                              //CostInitInvVisible_G := PlanDoc_PT."Plan Cost Init. Inv.";        //### EK Anfangsbestand
                                                                              //CostClosingInvVisible_G := PlanDoc_PT."Plan Cost Closing Inv.";   //### EK Anfangsbestand

            //### Mengen:
            QtySalesVisible_G := PlanDoc_PT."Plan Qty. Sale";                 //### Menge Verkauf
                                                                              //QtyInitInvVisible_G := PlanDoc_PT."Plan Qty. Init. Inv.";         //### Menge Anfangsbestand
                                                                              //QtyClosingInvVisible_G := PlanDoc_PT."Plan Qty. Closing Inv.";    //### Menge Endbestand
            QtyPurchVisible_G := PlanDoc_PT."Plan Qty. Purchase";             //### Menge Einkauf

            PercentageVisible_G := PlanDoc_PT."Plan Sales Percentage" and PlanDoc_PT."Auto Filter On Level Changing";    //### BEDAV ASH 160107

        end else begin
            //### VK-Werte:
            GrossSalesAmountVisible_G := PlanDocLevel_PT."Plan Sales Amount";       //### Bruttoumsatz
            DiscountVisible_G := PlanDocLevel_PT."Plan Sales Discount";             //### Rabatt
            SalesInclDiscountVisible_G := PlanDocLevel_PT."Plan Sal. Am. incl. Discount";   //### Umsatz inkl. Rabatt
                                                                                            //SalesInitInvVisible_G := PlanDocLevel_PT."Plan Sales Init. Inv.";       //### VK Anfangsbestand
                                                                                            //SalesInitClosingVisible_G := PlanDocLevel_PT."Plan Sales Closing Inv."; //### VK Endbestand
            ReductionVisible_G := PlanDocLevel_PT."Plan Gross Sales Pr. Reduction"; //### Abschrift (Brutto-Preisabschrift)
            SalesAmtPurchVisible_G := PlanDocLevel_PT."Plan Sales Am. Purchase";    //### VK Einkaufswert (Wareneingang)

            //### EK-Werte:
            CostOfSalesVisible_G := PlanDocLevel_PT."Plan Cost of Sales";           //### Wareneinsatz EK
            CostAmtPurchVisible_G := PlanDocLevel_PT."Plan Cost Am. Purchase";      //### EK WE (Limit)
                                                                                    //CostInitInvVisible_G := PlanDocLevel_PT."Plan Cost Init. Inv.";         //### EK Anfangsbestand
                                                                                    //CostClosingInvVisible_G := PlanDocLevel_PT."Plan Cost Closing Inv.";    //### EK Anfangsbestand

            //### Mengen:
            QtySalesVisible_G := PlanDocLevel_PT."Plan Qty. Sale";                 //### Menge Verkauf
                                                                                   //QtyInitInvVisible_G := PlanDocLevel_PT."Plan Qty. Init. Inv.";         //### Menge Anfangsbestand
                                                                                   //QtyClosingInvVisible_G := PlanDocLevel_PT."Plan Qty. Closing Inv.";    //### Menge Endbestand
            QtyPurchVisible_G := PlanDocLevel_PT."Plan Qty. Purchase";             //### Menge Einkauf

            PercentageVisible_G := PlanDocLevel_PT."Plan Sales Percentage" and PlanDoc_PT."Auto Filter On Level Changing";    //### BEDAV ASH 160107
        end;

        CurrPage.Update(false);
    end;
}

