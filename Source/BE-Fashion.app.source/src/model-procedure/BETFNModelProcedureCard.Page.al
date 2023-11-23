/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138687 "BET FN Model Procedure Card"
{
    // BEDAV DAN 11.11.16 Bild umgestellt auf Page Item Picture Part

    Caption = 'Model Procedure Card';
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Model Procedure Line";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("FashItem_GT.Description"; FashItem_GT.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Caption = 'Description';
                }
                field("Desc. 2"; FashItem_GT."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Caption = 'Description 2';
                }
                field("Task Code"; Rec."Task Code")
                {
                    ToolTip = 'Specifies the Task Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field("Preparation Date"; Rec."Preparation Date")
                {
                    ToolTip = 'Specifies the Preparation Date.';
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    begin
                        if Rec."Document No." <> '' then
                            Rec.OpenDocument(Rec);
                    end;
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ToolTip = 'Specifies the Sample Type.';
                }
                field("Kind of receiver"; Rec."Kind of receiver")
                {
                    ToolTip = 'Specifies the Kind of receiver.';
                }
                field(Receiver; Rec.Receiver)
                {
                    ToolTip = 'Specifies the Receiver.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ToolTip = 'Specifies the Receiver Name.';
                }
            }
            group(Input)
            {
                Caption = 'Input';
                field(MengenTyp1; QtyType_G)
                {
                    ToolTip = 'Specifies the Quantity Type1.';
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
                field(Var1; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = Var1Editable;
                }
                field(Var2; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = Var2Editable;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    Caption = 'Qty. per Variant';
                    DecimalPlaces = 0 : 3;
                }
                field(Date1; SourceShipDate_G)
                {
                    ToolTip = 'Specifies the Shipment Date.';
                    Caption = 'Shipment Date';
                    Visible = Date1Visible;
                }
                field(Var3; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = Var3Editable;
                }
                field(Var4; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Caption = 'Size Code';
                    Editable = Var4Editable;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1117300001; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            part(Control1117300003; "BET FN Model Assgd Colrs FactB")
            {
                SubPageLink = "Item No." = field("Item No.");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Create Document")
            {
                Caption = 'Create Document';
                ToolTip = 'Create Document';
                Image = NewDocument;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateDocQst: Label 'Create document according to task %1?', Comment = '%1';
                    DefineShipmentDateErr: Label 'Define shipment date.';
                begin
                    Rec.TestField(Status, Rec.Status::Open);

                    if ConfirmManagement.GetResponse(StrSubstNo(CreateDocQst, Rec.Description), false) then begin
                        if SourceShipDate_G = 0D then
                            Error(DefineShipmentDateErr);
                        case Rec."Kind of receiver" of
                            Rec."Kind of receiver"::Vendor:
                                Rec.CreateVendorSampleOrder(Rec, QtyType_G, SourceShipDate_G);
                            Rec."Kind of receiver"::Customer:
                                Rec.CreateCustomerSampleOrder(Rec, QtyType_G, SourceShipDate_G);
                        end;
                        Commit();
                        Rec.OpenDocument(Rec);
                    end;
                end;
            }
        }
        area(Navigation)
        {
            action("&Show Document")
            {
                Caption = 'Show Document';
                ToolTip = 'Show Document';
                Image = View;

                trigger OnAction()
                begin
                    // BEDAV USC 30.06.11
                    Rec.OpenDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Create Document_Promoted"; "&Create Document")
                {
                }
                actionref("&Show Document_Promoted"; "&Show Document")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        FashItem_GT.Get(Rec."Item No.");

        if Rec.Status <> Rec.Status::Open then begin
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
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        FashItem_GT.Init();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        FashItem_GT: Record Item;
        Date1Visible: Boolean;
        DateText1Visible: Boolean;
        MengenTyp1Visible: Boolean;
        MengenTyp2Visible: Boolean;
        MengenTyp3Visible: Boolean;
        Var1Editable: Boolean;
        Var2Editable: Boolean;
        Var3Editable: Boolean;
        Var4Editable: Boolean;
        SourceShipDate_G: Date;
        NoValidSelectionErr: Label '%1 is not a valid selection.', Comment = ' %1';
        QtyType_G: Option "Eine Variante","Pro Farbe eine Variante","Alle Varianten";

    procedure SwitchOnOff()
    begin
        case QtyType_G of
            QtyType_G::"Eine Variante":
                begin
                    Var1Editable := true;
                    Var2Editable := true;
                    Var3Editable := true;
                    Var4Editable := true;
                    Rec.Quantity := 1;
                end;
            QtyType_G::"Pro Farbe eine Variante":
                begin
                    Var1Editable := false;
                    Var2Editable := false;
                    Var3Editable := true;
                    Var4Editable := true;
                    Rec."Variant Code" := '';
                    Rec.Colour := '';
                    Rec."Size Run" := '';
                    Rec.Size := '';
                    Rec.Quantity := 1;
                end;
            QtyType_G::"Alle Varianten":
                begin
                    Var1Editable := false;
                    Var2Editable := false;
                    Var3Editable := false;
                    Var4Editable := false;
                    Rec."Variant Code" := '';
                    Rec.Colour := '';
                    Rec."Size Run" := '';
                    Rec.Size := '';
                    Rec.Quantity := 1;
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

    var
        UseAssignedColours: Boolean;
}

