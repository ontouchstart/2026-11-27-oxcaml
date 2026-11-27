FROM nixos/nix:latest
RUN git clone https://github.com/oxcaml/oxcaml.git
WORKDIR /oxcaml
RUN nix --extra-experimental-features nix-command --extra-experimental-features flakes develop --configure
RUN nix --extra-experimental-features nix-command --extra-experimental-features flakes develop --install
CMD nix --extra-experimental-features nix-command --extra-experimental-features flakes develop
