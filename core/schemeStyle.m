function st = schemeStyle(scheme)
% SCHEMESTYLE  Same colour / marker for a scheme in every figure of the project.
% BPSK has the largest marker so QPSK (identical BER per bit) stays visible inside it.
switch scheme
    case 'BPSK',         st.color = [0.00 0.45 0.74]; st.marker = 'o'; st.size = 11;
    case 'QPSK',         st.color = [0.85 0.10 0.10]; st.marker = 's'; st.size = 6;
    case 'QPSK_NonGray', st.color = [0.10 0.10 0.10]; st.marker = 'x'; st.size = 8;
    case '8PSK',         st.color = [0.75 0.00 0.75]; st.marker = 'd'; st.size = 7;
    case '16QAM',        st.color = [0.10 0.60 0.20]; st.marker = '^'; st.size = 8;
    case 'BFSK',         st.color = [0.90 0.50 0.00]; st.marker = 'v'; st.size = 7;
    otherwise,           st.color = [0 0 0];          st.marker = '.'; st.size = 6;
end
end
