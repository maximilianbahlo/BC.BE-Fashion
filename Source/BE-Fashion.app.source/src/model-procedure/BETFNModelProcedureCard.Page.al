/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138687 "BET FN Model Procedure Card"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Model Procedur Card';
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Model Procedure Line";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("FashItem_GT.Description"; FashItem_GT.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                }
                field("Desc. 2"; FashItem_GT."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Caption = 'Description 2';
                }
                field("Task Code"; "Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Preparation Date"; "Preparation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Preparation Date.';
                }
                field(Responsibility; Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field("Due Date"; "Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    begin
                        if "Document No." <> '' then
                            OpenDocument(Rec);
                    end;
                }
                field("Sample Type"; "Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field("Kind of receiver"; "Kind of receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Kind of receiver.';
                }
                field(Receiver; Receiver)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver.';
                }
                field("Receiver Name"; "Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
            }
            group(Input)
            {
                Caption = 'Input';
                field(MengenTyp1; QtyType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Type1.';
                    Caption = 'Quantity Type';
                    OptionCaption = 'One Variant,Per Colour one Variant,All Variants';

                    trigger OnValidate()
                    begin
                        if QtyType_G = QtyType_G::"Alle Varianten" then
                            AlleVariantenQtyTypeGOnValidat();
                        if QtyType_G = QtyType_G::"Pro Farbe eine Variante" then
                            ProFarbeeineVarQtyTypeGOnValid();
                        if QtyType_G = QtyType_G::"Eine Variante" then
                            EineVarianteQtyTypeGOnValidate();
                    end;
                }
                field(Var1; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = Var1Editable;
                }
                field(Var2; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = Var2Editable;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Caption = 'Qty. per Variant';
                    DecimalPlaces = 0 : 3;
                }
                field(Date1; SourceShipDate_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Caption = 'Shipment Date';
                    Visible = Date1Visible;
                }
                field(Var3; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = Var3Editable;
                }
                field(Var4; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Caption = 'Size';
                    Editable = Var4Editable;
                }
            }
        }
        area(factboxes)
        {
            part(Control1117300001; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control1117300003; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No.");
            }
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
        area(processing)
        {
            action("&Create Document")
            {
                ApplicationArea = All;
                Caption = '&Create Document';
                Tooltip = '&Create Document';
                Image = NewDocument;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CreateDocQst: Label 'Create document according to task %1?', Comment = '%1';
                    DefineShipmentDateErr: Label 'Define shipment date.';
                begin
                    TestField(Status, Status::Open);

                    if Confirm(CreateDocQst, false, Description) then begin
                        if SourceShipDate_G = 0D then
                            Error(DefineShipmentDateErr);
                        case "Kind of receiver" of
                            "Kind of receiver"::Vendor:
                                CreateVendorSampleOrder(Rec, QtyType_G, SourceShipDate_G);
                            "Kind of receiver"::Customer:
                                CreateCustomerSampleOrder(Rec, QtyType_G, SourceShipDate_G);
                        end;
                        Commit();
                        OpenDocument(Rec);
                    end;
                end;
            }
        }
        area(navigation)
        {
            action("&Show Document")
            {
                ApplicationArea = All;
                Caption = '&Show Document';
                Tooltip = '&Show Document';
                Image = View;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    // BEDAV USC 30.06.11
                    OpenDocument(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        FashItem_GT.Get("Item No.");

        if Status <> Status::Open then begin
            MengenTyp1Visible := false;
            MengenTyp2Visible := false;
            MengenTyp3Visible := false;
            Date1Visible := false;
            DateText1Visible := false;
        end;
    end;

    trigger OnInit()
    begin
        Var4Editable := true;
        Var3Editable := true;
        Var2Editable := true;
        Var1Editable := true;
        DateText1Visible := true;
        Date1Visible := true;
        MengenTyp3Visible := true;
        MengenTyp2Visible := true;
        MengenTyp1Visible := true;
    end;

    trigger OnOpenPage()
    begin
        FashItem_GT.Init();
    end;

    var
        FashItem_GT: Record Item;
        QtyType_G: Option "Eine Variante","Pro Farbe eine Variante","Alle Varianten";
        SourceShipDate_G: Date;
        [InDataSet]
        MengenTyp1Visible: Boolean;
        [InDataSet]
        MengenTyp2Visible: Boolean;
        [InDataSet]
        MengenTyp3Visible: Boolean;
        [InDataSet]
        Date1Visible: Boolean;
        [InDataSet]
        DateText1Visible: Boolean;
        [InDataSet]
        Var1Editable: Boolean;
        [InDataSet]
        Var2Editable: Boolean;
        [InDataSet]
        Var3Editable: Boolean;
        [InDataSet]
        Var4Editable: Boolean;
        NoValidSelectionErr: Label '%1 is not a valid selection.', Comment = ' %1';

    [Scope('OnPrem')]
    procedure SwitchOnOff()
    begin
        case QtyType_G of
            QtyType_G::"Eine Variante":
                begin
                    Var1Editable := true;
                    Var2Editable := true;
                    Var3Editable := true;
                    Var4Editable := true;
                    Quantity := 1;
                end;
            QtyType_G::"Pro Farbe eine Variante":
                begin
                    Var1Editable := false;
                    Var2Editable := false;
                    Var3Editable := true;
                    Var4Editable := true;
                    "Variant Code" := '';
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                    Quantity := 1;
                end;
            QtyType_G::"Alle Varianten":
                begin
                    Var1Editable := false;
                    Var2Editable := false;
                    Var3Editable := false;
                    Var4Editable := false;
                    "Variant Code" := '';
                    Colour := '';
                    "Size Run" := '';
                    Size := '';
                    Quantity := 1;
                end;
        end;
        CurrPage.Update();
    end;

    local procedure EineVarianteQtyTypeGOnAfterVal()
    begin
        SwitchOnOff();
    end;

    local procedure ProFarbeeineVarQtyTypeGOnAfter()
    begin
        SwitchOnOff();
    end;

    local procedure AlleVariantenQtyTypeGOnAfterVa()
    begin
        SwitchOnOff();
    end;

    local procedure EineVarianteQtyTypeGOnValidate()
    begin
        if not (MengenTyp1Visible) then
            Error(NoValidSelectionErr, QtyType_G);
        EineVarianteQtyTypeGOnAfterVal();
    end;

    local procedure ProFarbeeineVarQtyTypeGOnValid()
    begin
        if not (MengenTyp2Visible) then
            Error(NoValidSelectionErr, QtyType_G);
        ProFarbeeineVarQtyTypeGOnAfter();
    end;

    local procedure AlleVariantenQtyTypeGOnValidat()
    begin
        if not (MengenTyp3Visible) then
            Error(NoValidSelectionErr, QtyType_G);
        AlleVariantenQtyTypeGOnAfterVa();
    end;
}

