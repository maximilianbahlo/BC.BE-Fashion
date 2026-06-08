namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using Microsoft.Inventory.Item;
using System.Utilities;

page 5079395 "Item Fast Entry"
{
    PageType = Document;
    UsageCategory = Tasks;
    ApplicationArea = All;
    Caption = 'Item Fast Entry';
    SourceTable = "Item Fast Entry Item";
    SourceTableTemporary = true;
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    DataCaptionFields = "Vendor No.", "Brand Code", "Season Code";

    layout
    {
        area(Content)
        {
            group(ItemData)
            {
                Caption = 'Item Data';

                field("Season Code"; Rec."Season Code")
                {
                    QuickEntry = false;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Season Code" <> xRec."Season Code";
                    end;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    NotBlank = true;
                    ShowMandatory = true;
                    Editable = this.PageEditable and not this.CalledFromPurchaseOrder;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Vendor No." <> xRec."Vendor No.";
                    end;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    QuickEntry = false;
                }
                field("Retail Consignment Type"; Rec."Retail Consignment Type")
                {
                    Editable = (Rec."Vendor Retail Consignment Type" <> Rec."Retail Consignment Type"::" ");
                    QuickEntry = false;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Retail Consignment Type" <> xRec."Retail Consignment Type";
                    end;
                }
                field("Brand Code"; Rec."Brand Code")
                {
                    Visible = BrandVisible;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Brand Code" <> xRec."Brand Code";
                    end;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Vendor Item No." <> xRec."Vendor Item No.";
                    end;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    NotBlank = true;
                    ShowMandatory = true;
                    Editable = this.PageEditable;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Item Category Code" <> xRec."Item Category Code";
                    end;
                }
                field("Division Code"; Rec."Division Code")
                {
                    Visible = this.DivisionVisible;
                    QuickEntry = false;
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                    Visible = this.MainWaregroupVisible;
                    QuickEntry = false;
                }
                field(Description; Rec.Description)
                {
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Description" <> xRec."Description";
                    end;
                }
                field("Description 2"; Rec."Description 2")
                {
                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Description 2" <> xRec."Description 2";
                    end;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Editable = ((Rec."Retail Consignment Type" = Rec."Retail Consignment Type"::" ") or (Rec."Retail Consignment Margin %" = 0)) and PageEditable;
                    ShowMandatory = ((Rec."Retail Consignment Type" = Rec."Retail Consignment Type"::" ") or (Rec."Retail Consignment Margin %" = 0));

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Unit Cost (LCY)" <> xRec."Unit Cost (LCY)";
                    end;
                }
                field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                {
                    ShowMandatory = true;
                    Editable = PageEditable;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Gross Sales Price (LCY)" <> xRec."Gross Sales Price (LCY)";
                    end;
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    Editable = PageEditable;
                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Label Price (LCY)" <> xRec."Label Price (LCY)";
                    end;
                }
                field("Calculation %"; Rec."Calculation %")
                {
                    Editable = ((Rec."Retail Consignment Type" = Rec."Retail Consignment Type"::" ") or (Rec."Retail Consignment Margin %" = 0)) and PageEditable;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Calculation %" <> xRec."Calculation %";
                    end;
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                    QuickEntry = false;
                }
            }

            group(Information)
            {
                Caption = 'Information';

                field("Retail Cust. Price Gr. Code"; Rec."Retail Cust. Price Gr. Code")
                {
                    QuickEntry = false;
                    Importance = Promoted;
                }
                field("Vendor Retail Consignment Type"; Rec."Vendor Retail Consignment Type")
                {
                    QuickEntry = false;
                    Importance = Promoted;
                }
                field("Retail Consignment Margin %"; Rec."Retail Consignment Margin %")
                {
                    QuickEntry = false;
                    Importance = Promoted;
                    BlankZero = true;
                }
                field("Ident Number Type"; Rec."Ident Number Type")
                {
                    QuickEntry = false;
                    Importance = Promoted;
                    Editable = this.PageEditable;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Ident Number Type" <> xRec."Ident Number Type";
                    end;
                }
                field("Label Type"; Rec."Label Type")
                {
                    QuickEntry = false;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        if not this.DataEntered then
                            this.DataEntered := Rec."Label Type" <> xRec."Label Type";
                    end;
                }
            }

            part(Colours; "Item Fast Entry Colour Part")
            {
                Caption = 'Colours';
                Editable = (Rec."Item Category Code" <> '') and (Rec."Vendor No." <> '');
                UpdatePropagation = Both;
            }

            field(LastItemNo; LastItemNo)
            {
                Caption = 'Last Item No.';
                ToolTip = 'Shows the item number of the last created item.';
                Editable = false;
                QuickEntry = false;
                TableRelation = Item."No.";
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateItem)
            {
                Caption = 'Create Item';
                ToolTip = 'Create the item and its variants based on the entered data.';
                Image = NewItem;
                Enabled = CreateItemButtonEnabled;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateItemQst: Label 'Do you want to create the item, item variants, prices and GTINs based on the entered data?';
                    ItemCreatedMsg: Label 'The item %1 was created successfully.', Comment = '%1 item no.';
                begin
                    if not ConfirmManagement.GetResponse(CreateItemQst, true) then
                        Error('');

                    this.LastItemNo := CurrPage.Colours.Page.CreateItem();

                    this.ClearPageForNextItem();

                    if this.CalledFromPurchaseOrder then
                        CurrPage.Close()
                    else
                        Message(ItemCreatedMsg, this.LastItemNo);
                end;
            }

            action(ClearPageAction)
            {
                Caption = 'Clear Page';
                ToolTip = 'Clear all entered data on the page.';
                Image = ClearLog;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    ClearPageQst: Label 'You changed some data in the page but did not create the item. Do you really want to clear the page and discard the data?';
                begin
                    if this.DataEntered or CurrPage.Colours.Page.GetDataEntered() then
                        if not ConfirmManagement.GetResponse(ClearPageQst) then
                            Error('');

                    this.ClearPage();
                end;
            }

            action(ApplyItemTemplate)
            {
                Caption = 'Apply Item Template';
                ToolTip = 'Apply an item template to the current item data.';
                Image = Template;
                Enabled = this.PageEditable;

                trigger OnAction()
                var
                    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                begin
                    ItemFastEntryMgt.SelectAndApplyItemTemplateToItemFastEntryItem(Rec, this.CalledFromPurchaseOrder);

                    if not this.DataEntered then
                        this.DataEntered := true;
                end;
            }
        }

        area(Promoted)
        {
            actionref(CreateItem_Promoted; CreateItem)
            {
            }

            actionref(ClearPage_Promoted; ClearPageAction)
            {
            }

            actionref(ApplyItemTemplate_Promoted; ApplyItemTemplate)
            {
            }
        }
    }

    trigger OnInit()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Clear(Rec);
        Rec.Insert(true);
        PageEditable := true;

        CurrPage.Colours.Page.SetItemFastEntryItem(Rec);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if not BETFNFashionSetup."Use Item Category" then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Use Item Category"));
        //BETFNFashionSetup.TestField("Use Item Category");

        this.MainWaregroupVisible := BETFNFashionSetup."Main Waregroups used";
        this.DivisionVisible := BETFNFashionSetup."Division used";
        this.BrandVisible := BETFNFashionSetup."Brands used";
        this.DataEntered := false;
        this.CreateItemButtonEnabled := false;
        this.LastItemNo := '';
        this.CalledFromPurchaseOrder := false;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ReallyClosePageQst: Label 'You changed some data in the page but did not create the item. Do you really want to close the page and discard the data?';
    begin
        if not this.DataEntered then
            this.DataEntered := CurrPage.Colours.Page.GetDataEntered();

        if this.DataEntered then
            exit(ConfirmManagement.GetResponse(ReallyClosePageQst));

        exit(true);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        this.PageEditable := not CurrPage.Colours.Page.LinesExist();
        this.CreateItemButtonEnabled := this.CreateItemEnabled();
    end;

    protected var
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
        BrandVisible: Boolean;
        DataEntered: Boolean;
        PageEditable: Boolean;
        CreateItemButtonEnabled: Boolean;
        LastItemNo: Code[20];

        CalledFromPurchaseOrder: Boolean;

    local procedure CreateItemEnabled(): Boolean
    begin
        exit((Rec."Item Category Code" <> '') and (Rec."Vendor No." <> '') and CurrPage.Colours.Page.LinesExist());
    end;

    local procedure ClearPageForNextItem()
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        CurrPage.Colours.Page.ClearPage();

        ItemFastEntryMgt.ClearItemFastEntryItemSelectiveFields(Rec);

        this.PageEditable := true;
        this.CreateItemButtonEnabled := false;
        this.DataEntered := false;
    end;

    local procedure ClearPage()
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        CurrPage.Colours.Page.ClearPage();

        this.PageEditable := true;
        this.CreateItemButtonEnabled := false;
        this.DataEntered := false;

        ItemFastEntryMgt.ClearItemFastEntryItemRecord(Rec, this.CalledFromPurchaseOrder);
        Rec.Modify();
    end;

    internal procedure SetCalledFromPurchaseOrder(CalledFromPurchaseOrder2: Boolean)
    begin
        this.CalledFromPurchaseOrder := CalledFromPurchaseOrder2;
    end;

    internal procedure SetData(ItemFastEntryItem: Record "Item Fast Entry Item")
    begin
        Rec.TransferFields(ItemFastEntryItem, false);
        Rec.Modify();
    end;

    internal procedure GetLastItemNo(): Code[20]
    begin
        exit(this.LastItemNo);
    end;
}
