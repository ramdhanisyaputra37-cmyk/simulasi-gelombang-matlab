% ---------------------------------------------------------
% Simulasi Gelombang 1D: snapshot pada waktu t = 0, T/4, T/2, 3T/4, T
% ---------------------------------------------------------
clear; close all; clc;

% Parameter fisik & domain
c  = 1.0;      % kecepatan rambat
L  = 1.0;      % panjang domain
Nx = 200;       % jumlah grid ruang
dx = L / Nx;
x  = linspace(0, L, Nx+1);

% Parameter waktu
T  = 2.0;       % total waktu simulasi
dt = 0.9 * dx / c;  % CFL < 1
Nt = round(T / dt);

% Kondisi awal gelombang (Gaussian pulse)
u0 = exp(-100 * (x - 0.5).^2);   % posisi awal
u1 = u0;                         % kecepatan awal nol

% Simpan solusi untuk snapshot
u_t0   = u0;
u_tT4  = [];
u_tT2  = [];
u_t3T4 = [];
u_tT   = [];

% Skema numerik (FDM eksplisit)
u_old = u0;
u     = u1;

for n = 1:Nt
    % update solusi (skema central difference)
    u_new = zeros(size(u));
    for i = 2:Nx
        u_new(i) = 2*u(i) - u_old(i) + (c*dt/dx)^2 * (u(i+1) - 2*u(i) + u(i-1));
    end

    % kondisi batas
    u_new(1)   = 0;
    u_new(end) = 0;

    % update variabel
    u_old = u;
    u     = u_new;

    % Ambil snapshot
    t_now = n * dt;

    if isempty(u_tT4) && t_now >= T/4
        u_tT4 = u;
    end
    if isempty(u_tT2) && t_now >= T/2
        u_tT2 = u;
    end
    if isempty(u_t3T4) && t_now >= 3*T/4
        u_t3T4 = u;
    end
end

% Snapshot terakhir adalah t = T
u_tT = u;

% ---------------------------------------------------------
% Plot grafik terpisah
% ---------------------------------------------------------
figure;

subplot(2,3,1)
plot(x, u_t0, 'LineWidth', 1.6)
title('t = 0')
xlabel('x'); ylabel('u(x,t)')

subplot(2,3,2)
plot(x, u_tT4, 'LineWidth', 1.6)
title('t = T/4')
xlabel('x'); ylabel('u(x,t)')

subplot(2,3,3)
plot(x, u_tT2, 'LineWidth', 1.6)
title('t = T/2')
xlabel('x'); ylabel('u(x,t)')

subplot(2,3,4)
plot(x, u_t3T4, 'LineWidth', 1.6)
title('t = 3T/4')
xlabel('x'); ylabel('u(x,t)')

subplot(2,3,5)
plot(x, u_tT, 'LineWidth', 1.6)
title('t = T')
xlabel('x'); ylabel('u(x,t)')
