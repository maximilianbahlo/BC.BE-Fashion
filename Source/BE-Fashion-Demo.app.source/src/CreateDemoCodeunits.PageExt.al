namespace BeTerna.Fashion.Demo;

using Microsoft.Finance.RoleCenters;

pageextension 5594401 "Create Demo Codeunits" extends "Business Manager Role Center"
{
    actions
    {
        addlast(embedding)
        {
            action("Run Demo Data")
            {
                ApplicationArea = All;
                Caption = 'Create Fashion Demo Data';
                ToolTip = 'Run the BE-Fashion Inventory demo data setup.';
                Image = Calculate;
                RunObject = codeunit "Create Demo Codeunits";
            }
        }
    }
}