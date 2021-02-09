/**
 * Execute the OnReady trigger of the control add-in
 */
Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnReady", []);

/**
 * Cleanup the UI in order to increase screen space
 */
let el = parent.document.querySelector('.ms-Fabric .ms-nav-layout-content');
if (el) {
    el.firstChild.setAttribute("style", "display: none !important;");
    el.lastChild.firstChild.setAttribute("style", "margin-top: 12px !important; margin-bottom: 0 !important; font-size: 20pt !important;");
}
el = parent.document.querySelector('.ms-nav-layout-main.ms-nav-scrollable');
if (el) {
    el.setAttribute("style", "padding: 0 !important;");
}