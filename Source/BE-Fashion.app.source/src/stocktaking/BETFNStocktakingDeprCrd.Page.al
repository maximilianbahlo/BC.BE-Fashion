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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ToolTip = 'Specifies the Stocktaking Date.';
                }
                field("Calculation Base"; Rec."Calculation Base")
                {
                    ToolTip = 'Specifies the Calculation Base.';
                    Editable = "Calculation BaseEditable";
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Depreciation Type"; Rec."Depreciation Type")
                {
                    ToolTip = 'Specifies the Depreciation Type.';
                }
                field("Number of Item Categories"; Rec."Number of Item Categories")
                {
                    ToolTip = 'Specifies the Number of Item Categories.';
                }
                field("No. of Divisions"; Rec."No. of Divisions")
                {
                    ToolTip = 'Specifies the number of Divisions.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ToolTip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ToolTip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ToolTip = 'Specifies the Depreciation Amount.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Stockt. Depreciation")
            {
                Caption = 'Stockt. Depreciation';
                action("&Division")
                {
                    Caption = 'Division';
                    ToolTip = 'Division';
                    Image = Help;
                    RunObject = page "BET FN Stocktaking Depr Div Lt";
                    RunPageLink = "No." = field("No.");
                }
                action("Item &Category")
                {
                    Caption = 'Item Category';
                    ToolTip = 'Item Category';
                    Image = Category;
                    RunObject = page "BET FN Stock Depr Item Cat Lt";
                    RunPageLink = "No." = field("No."),
                                  "Stocktaking Date" = field("Stocktaking Date");
                }
                action("&Items")
                {
                    Caption = 'Items';
                    ToolTip = 'Items';
                    Image = Item;
                    RunObject = page "BET FN Stocktaking Depr Invt";
                    RunPageLink = "No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Prepare Evaluation")
                {
                    Caption = 'Prepare Evaluation';
                    ToolTip = 'Prepare Evaluation';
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
                    Caption = 'Calculate Values';
                    ToolTip = 'Calculate Values';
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
                Caption = 'Print';
                action("&Print Stocktaking")
                {
                    Caption = 'Print Stocktaking';
                    ToolTip = 'Print Stocktaking';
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
                    Caption = 'Print Stocktaking Item Category/Season';
                    ToolTip = 'Print Stocktaking Item Category/Season';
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
        "Calculation BaseEditable": Boolean;
}

