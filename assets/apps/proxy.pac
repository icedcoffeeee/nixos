function FindProxyForURL(url, host) {
  // Bypass local addresses
  if (isPlainHostName(host) || shExpMatch(host, "*.local") ||
      isInNet(dnsResolve(host), "127.0.0.0", "255.0.0.0") ||
      isInNet(dnsResolve(host), "192.168.0.0", "255.255.0.0")) {
    return "DIRECT";
  }
  // Use TetherFuseNet proxy ONLY when connected to its 192.168.49.x hotspot
  if (isInNet(myIpAddress(), "192.168.49.0", "255.255.255.0")) {
    return "PROXY 192.168.49.1:8228";
  }
  // Otherwise use normal internet directly
  return "DIRECT";
}
