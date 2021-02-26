/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079359 "BET FN Stocktaking Depr Crd"
{

    Caption = 'Stocktaking Depreciation Card';
    PageType = Card;
    SourceTable = "BET FN Stocktaking Depr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                }
                field("Calculation Base"; Rec."Calculation Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Base.';
                    Editable = "Calculation BaseEditable";
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Depreciation Type"; Rec."Depreciation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Type.';
                }
                field("Number of Item Categories"; Rec."Number of Item Categories")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Item Categories.';
                }
                field("No. of Divisions"; Rec."No. of Divisions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Divisions.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Stockt. Depreciation")
            {
                Caption = '&Stockt. Depreciation';
                action("&Division")
                {
                    ApplicationArea = All;
                    Caption = '&Division';
                    Tooltip = '&Division';
                    Image = Help;
                    RunObject = Page "BET FN Stocktaking Depr Div Lt";
                    RunPageLink = "No." = FIELD("No.");
                }
                action("Item &Category")
                {
                    ApplicationArea = All;
                    Caption = 'Item &Category';
                    Tooltip = 'Item &Category';
                    Image = Category;
                    RunObject = Page "BET FN Stock Depr Item Cat Lt";
                    RunPageLink = "No." = FIELD("No."),
                                  "Stocktaking Date" = FIELD("Stocktaking Date");
                }
                action("&Items")
                {
                    ApplicationArea = All;
                    Caption = '&Items';
                    Tooltip = '&Items';
                    Image = Item;
                    RunObject = Page "BET FN Stocktaking Depr Invt";
                    RunPageLink = "No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Prepare Evaluation")
                {
                    ApplicationArea = All;
                    Caption = 'Prepare Evaluation';
                    Tooltip = 'Prepare Evaluation';
                    Image = Evaluate;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        Rec.TestField("Stocktaking Date");
                        Rec.TestField(Status, Rec.Status::Open);

                        StocktakingAmortise_GT.SetRange("No.", Rec."No.");
                        StocktakingAmortise_GT.SetRange("Stocktaking Date", Rec."Stocktaking Date");
                        Report.RunModal(Report::"BET FN Prepare Stock Depr", true, false, StocktakingAmortise_GT);
                    end;
                }
                action("&Calculate Values")
                {
                    ApplicationArea = All;
                    Caption = '&Calculate Values';
                    Tooltip = '&Calculate Values';
                    Image = Calculate;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        StocktakingAmortise_GT.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Calculate Stock Depr", true, false, StocktakingAmortise_GT);
                    end;
                }
            }
            group("&Print")
            {
                Caption = '&Print';
                action("&Print Stocktaking")
                {
                    ApplicationArea = All;
                    Caption = '&Print Stocktaking';
                    Tooltip = '&Print Stocktaking';
                    Image = PrintReport;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        StocktakingAmortise_GT.SetRange("No.", Rec."No.");
                        if StocktakingAmortise_GT.Find('-') then
                            Report.Run(Report::"BET FN Stocktaking By Valn", true, false, StocktakingAmortise_GT);
                    end;
                }
                action("Print &Stocktaking Item Category/Season")
                {
                    ApplicationArea = All;
                    Caption = 'Print &Stocktaking Item Category/Season';
                    Tooltip = 'Print &Stocktaking Item Category/Season';
                    Image = PrintReport;
                    Ellipsis = true;

                    trigger OnAction()
                    begin
                        StocktakingAmortise_GT.SetRange("No.", Rec."No.");
                        if StocktakingAmortise_GT.Find('-') then
                            Report.Run(Report::"BET FN Stock Item Cat Seas", true, false, StocktakingAmortise_GT);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Status = Rec.Status::Open then
            "Calculation BaseEditable" := true
        else
            "Calculation BaseEditable" := false;
    end;

    trigger OnInit()
    begin
        "Calculation BaseEditable" := true;
    end;

    var
        StocktakingAmortise_GT: Record "BET FN Stocktaking Depr";
        [InDataSet]
        "Calculation BaseEditable": Boolean;
}

