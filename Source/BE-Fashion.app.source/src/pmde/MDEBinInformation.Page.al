/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407721 "MDE Bin Information"
{
    Caption = 'MDE Bin Information';
    Editable = false;
    SourceTable = Bin;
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
            field("Bin_GT.Code"; Bin_GT.Code)
            {
                ApplicationArea = All;
                Caption = 'Bin';
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Specifies the Bin.';
            }
            field("Bin_GT.""Location Code"""; Bin_GT."Location Code")
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                ToolTip = 'Specifies the Location from the bin.';
            }
            field("Bin_GT.""Zone Code"""; Bin_GT."Zone Code")
            {
                ApplicationArea = All;
                Caption = 'Zone Code';
                ToolTip = 'Specifies the Zone from the Bin.';
            }
            field("Bin_GT.Empty"; Bin_GT.Empty)
            {
                ApplicationArea = All;
                Caption = 'Is Empty';
                ToolTip = 'Specifies whether the bin is empty.';
            }
            field("Bin_GT.""No. of Bin Contents"""; Bin_GT."No. of Bin Contents")
            {
                ApplicationArea = All;
                Caption = 'No. of SKUs';
                ToolTip = 'Specifies no. of variants on this bin.';
            }
            field("Bin_GT.""Last Phys. Inv. Date"""; Bin_GT."Last Phys. Inv. Date")
            {
                ApplicationArea = All;
                Caption = 'Last Phys. Inv. Date';
                ToolTip = 'Specifies the last inventory date on this bin.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Bins';
                Image = Bins;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Clear(MDEGeneralMgt_GC);
                    if not MDEGeneralMgt_GC.BinInformationShowSkusFromBin(Bin_GT."Location Code", Bin_GT.Code) then begin
                        MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText);
                    end;
                end;
            }
        }
    }

    var
        Employee_GT: Record Employee;
        Bin_GT: Record Bin;
        MDEGeneralMgt_GC: Codeunit "MDE General Mgt.";
        MDEInformationMgt_GC: Codeunit "MDE Information Mgt.";
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox;
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
        NodeID_G: Option GuidingButtonID,ResetButtonID,PutBoxID;
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.';
        BinContentLbl: Label 'Bin';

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
          'value:' + 'Stellplatz' + ',width:100%');

        CurrPage.Xpansion.AddElement(
          Format(XpansionElements_G::PutBox),
          Format(NodeID_G::PutBoxID),
          '', // Parent
          'value:,title:' + MDEInformationMgt_GC.GetMDEScanTitle + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true0');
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
        MDEGeneralMgt_GC.LookUpBin(LocationCode_G, Bin_GT, Value_P);
    end;

    local procedure StartNodePutBoxID(EventName_P: Text; Value_P: Text; var HasError_P: Boolean)
    begin
        if (not DeactivateScan_G) and (EventName_P in ['change', 'keypress']) then begin
            if Value_P <> '' then begin
                if not MDEGeneralMgt_GC.LookUpBin(LocationCode_G, Bin_GT, Value_P) then
                    PlaySound(XpansionAudio_G::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value_P));
                Bin_GT.CalcFields("No. of Bin Contents");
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
}

