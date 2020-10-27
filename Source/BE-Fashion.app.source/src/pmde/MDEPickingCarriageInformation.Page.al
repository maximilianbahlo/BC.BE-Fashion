/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407725 "MDE PickingCarriageInformation"
{
    Caption = 'MDE Bin Information';
    DeleteAllowed = false;
    Editable = false;
    ModifyAllowed = false;
    SourceTable = "Picking Carriage Header";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            {

                trigger ControlAddInReady()
                begin
                    InitXpansionMDE;
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDE(nodeID, eventName, value);
                end;

                trigger CloseRequested()
                begin
                end;
            }
            field("No."; "No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies then Document No for this Document.';
            }
            field(Description; Description)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the description for this Document.';
            }
            field(Type; Type)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Typ of Picking Carriage.';
            }
            field("Location Code"; "Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the picking carriage belongs to the location.';
            }
            field("User-ID Picking"; "User-ID Picking")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User, who create this document.';
            }
            field(Status; Status)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
            }
            field("No. Of Container"; "No. Of Container")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the no. of Container to a picking carriage.';
            }
            field("No. Of Container in Used"; "No. Of Container in Used")
            {
                ApplicationArea = All;
                ColumnSpan = 3;
                Editable = false;
                RowSpan = 3;
                ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
                Width = 100;
            }
            field("Warehouse Activity Header Type"; "Warehouse Activity Header Type")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
            }
            field("Warehouse Activity Header No."; "Warehouse Activity Header No.")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
    }

    trigger OnOpenPage()
    begin
        Clear(Rec);
    end;

    var
        PickingCarriageHeader_GT: Record "Picking Carriage Header";
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEInformationMgt_GC: Codeunit "MDE Information Mgt.";
        MDEMultiPickWhseMgt_GC: Codeunit "MDE Multi Pick Whse. Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID;
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.';

    local procedure CheckWhseEmployee()
    var
        Text001_L: Label 'One default location have to be assigned to user %1.';
        Text002_L: Label 'Location %1, User %2 are no employees assigned.';
    begin
    end;

    local procedure InitXpansionMDE()
    begin
        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PushButton),
          Format(NodeID_G::GuidingButtonID),
          '', // Parent
          'value:' + 'Kommissionierwagen' + ',width:100%');

        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PutBox),
          Format(NodeID_G::PutBoxID),
          '', // Parent
          'value:,title:' + MDEInformationMgt_GC.GetPickingCarriageCaption + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true0');
    end;

    local procedure HandleXpansionMDE(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    var
        HasError_L: Boolean;
    begin
        //bei Page öffnen wird auch das Event verwendet, und bei Init muss nix ausgeführt werden
        if EventName_P = 'init' then
            exit;

        case NodeID_P of
            Format(NodeID_G::GuidingButtonID):
                NodeID_G := NodeID_G::GuidingButtonID;
            Format(NodeID_G::ResetButtonID):
                NodeID_G := NodeID_G::ResetButtonID;
            Format(NodeID_G::PutBoxID):
                NodeID_G := NodeID_G::PutBoxID;
        end;

        case NodeID_G of
            NodeID_G::GuidingButtonID:
                StartNodeGuidingButtonID(Value_P);
            NodeID_G::PutBoxID:
                StartNodePutBoxID(EventName_P, Value_P, HasError_L);
        end;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.Xpansion.UpdateElement(
             Format(NodeID_G::PutBoxID),
             'init',
             'value:');
    end;

    local procedure PlaySound(XpansionAudio_P: Option " ",Hint,Success,Error,ErrorScan; Message_P: Text)
    begin
        case XpansionAudio_P of
            XpansionAudio_P::Error:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Error));
            XpansionAudio_P::ErrorScan:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::ErrorScan));
            XpansionAudio_P::Hint:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_P::Hint));
            XpansionAudio_P::Success:
                CurrPage.Xpansion.PlaySound(Format(XpansionAudio_G::Success));
            XpansionAudio_P::" ":
                ;
        end;
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        if Activate_P then begin
            DeactivateScan_G := not Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'false')
        end else begin
            DeactivateScan_G := Activate_P;
            CurrPage.Xpansion.UpdateElement(
              Format(NodeID_G::PutBoxID),
              'keypressevent',
              'true');
        end;
    end;

    local procedure "###Node###"()
    begin
    end;

    local procedure StartNodeGuidingButtonID(Value_P: Text)
    begin
        Clear(Value_P);
        Clear(Rec);
        MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, '', 6);
        InsertPickingCarriageToShow;
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            Clear(Rec);
            if Value_P <> '' then begin
                if not MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, Value_P, 6) then begin
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ValueIsNotValidErr, MDEInformationMgt_GC.GetPickingCarriageCaption, Value_P));
                end else begin
                    InsertPickingCarriageToShow;
                end;

            end;
        end else begin
            PlaySound(XpansionAudio_G::Error, '');
        end;
    end;

    local procedure StartNodeToggleSwitch(Value_P: Text)
    begin
    end;

    local procedure StartNodeQuantityField(Value_P: Text)
    var
        DecimalBuffer_L: Decimal;
    begin
    end;

    local procedure InsertPickingCarriageToShow()
    begin
        Reset;
        DeleteAll;
        if PickingCarriageHeader_GT."No." <> '' then begin
            Rec.Init();
            Rec.TransferFields(PickingCarriageHeader_GT);
            Rec.Insert();
            Rec.Get(PickingCarriageHeader_GT."No.");
            CurrPage.Update;
        end;
    end;
}

