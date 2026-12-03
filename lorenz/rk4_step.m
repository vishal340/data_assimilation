function x_next = rk4_step(f, t, x, dt, p)
k1 = f(t,        x,            p);
k2 = f(t+dt/2,   x+0.5*dt*k1,  p);
k3 = f(t+dt/2,   x+0.5*dt*k2,  p);
k4 = f(t+dt,     x+dt*k3,      p);
x_next = x + (dt/6) * (k1 + 2*k2 + 2*k3 + k4);
end
