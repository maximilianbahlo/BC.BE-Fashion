namespace BeTerna.Fashion.Commission.Demo;

using Microsoft.DemoTool;

enumextension 5595262 BETFNCommissionDemoModule extends "Contoso Demo Data Module"
{
    value(5595262; BETFNFashionCommission)
    {
        Caption = 'BE-Fashion Commission';
        Implementation = "Contoso Demo Data Module" = CommissionDemoImpl;
    }
}
