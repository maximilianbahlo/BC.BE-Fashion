/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
page 5079397 "BET FN Price List Whole Sale"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price List Whole Sale';
    PageType = Document;
    SourceTable = "BET FN Price List Whole Sale";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Price List Code"; Rec."Price List Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price List Code.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Price List Type"; Rec."Price List Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price List Type.';
                    Editable = "Price List TypeEditable";
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Price Group"; Rec."Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                }
                field("Calculation Model"; Rec."Calculation Model")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Model.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Verifying Date"; Rec."Verifying Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Verifying Date.';
                }
                field("Verified by User ID"; Rec."Verified by User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Verified by User ID.';
                }
            }
            part(Subform; "BET FN Price Lt Whl Sale Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Price List Code" = FIELD("Price List Code");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("&Calculation")
                {
                    ApplicationArea = All;
                    Caption = '&Calculation';
                    Tooltip = '&Calculation';
                    Image = CalculateDiscount;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    begin
                        Commit();
                        CurrPage.Subform.Page.ShowCard();
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create Price List")
                {
                    ApplicationArea = All;
                    Caption = 'Create Price List';
                    Tooltip = 'Create Price List';
                    Image = Price;

                    trigger OnAction()
                    begin
                        PriceListCreation_GR.DefListe(Rec);
                        PriceListCreation_GR.RunModal();
                        Clear(PriceListCreation_GR);
                        Renumbering(false);

                        CurrPage.Update();
                    end;
                }
                action("&Renumbering")
                {
                    ApplicationArea = All;
                    Caption = '&Renumbering';
                    Tooltip = '&Renumbering';
                    Image = SuggestNumber;

                    trigger OnAction()
                    begin
                        Renumbering(true);
                    end;
                }
                separator(Action1117300019)
                {
                }
                action("Update Prices a.s.o.")
                {
                    ApplicationArea = All;
                    Caption = 'Update Prices a.s.o.';
                    Tooltip = 'Update Prices a.s.o.';
                    Image = PriceAdjustment;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        TransferPricesQst: Label 'Now the prices will be transfered in to Sales Price Table?';
                        SpecialPricesMsg: Label 'Attention: Special Prices for Customer Price Group "%1", DIS-Prices will not be transfered.', Comment = '%1';
                    begin
                        Rec.TestField(Status, Rec.Status::Open);
                        if not Confirm(TransferPricesQst, false) then
                            exit;
                        PriceListHeader_GT.SetRange("Price List Code", Rec."Price List Code");
                        if PriceListHeader_GT.Find('-') then begin
                            if PriceListHeader_GT."Price Group" <> '' then
                                Message(SpecialPricesMsg, PriceListHeader_GT."Price Group");
                            Report.RunModal(Report::"BET FN Price Lt Crts Sales Pr", true, false, PriceListHeader_GT);
                        end;
                    end;
                }
            }
            action("&Print")
            {
                ApplicationArea = All;
                Caption = '&Print';
                Tooltip = '&Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                RunPageOnRec = true;

                trigger OnAction()
                begin
                    Rec.SetRecFilter();
                    Report.Run(Report::"BET FN Price List Whole Sale", true, true, Rec);
                    Rec.Reset();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PriceListLine_GT.SetRange(PriceListLine_GT."Price List Code", Rec."Price List Code");
        if PriceListLine_GT.Find('-') then
            "Price List TypeEditable" := false
        else
            "Price List TypeEditable" := true;

        if Rec."Price List Type" = Rec."Price List Type"::Item then
            CurrPage.Subform.Page.ShowSizeCulumn(false)
        else
            CurrPage.Subform.Page.ShowSizeCulumn(true);
    end;

    trigger OnInit()
    begin
        "Price List TypeEditable" := true;
    end;

    var
        PriceListHeader_GT: Record "BET FN Price List Whole Sale";
        PriceListLine_GT: Record "BET FN Price List Ln Whl Sale";
        PriceListCreation_GR: Report "BET FN Price List Creation";
        Counter_G: Integer;
        [InDataSet]
        "Price List TypeEditable": Boolean;

    [Scope('OnPrem')]
    procedure Renumbering(WithConfirm_P: Boolean)
    var
        RenumberPriceListQst: Label 'Renumber Price List?';
    begin
        if WithConfirm_P then
            if not Confirm(RenumberPriceListQst, false) then
                exit;
        PriceListLine_GT.Reset();
        PriceListLine_GT.SetRange("Price List Code", Rec."Price List Code");
        Counter_G := 0;
        if PriceListLine_GT.Find('-') then
            repeat
                Counter_G := Counter_G + 1;
                PriceListLine_GT."Pos." := Counter_G;
                PriceListLine_GT.Modify();
            until PriceListLine_GT.Next() = 0;
    end;
}

