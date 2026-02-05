Implemented a single stage pipeline register with valid/ready handhshake protocol using system verilog
Design features-

1)Handshaking-
a)data is transferred when valid_in and ready_in both are fired
b)data is transferred when valid_out and ready_out both rae fired
c)backpressure safe

2)Flow_through is supported

3)Validated (no assertion failure)
