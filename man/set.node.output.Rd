\name{set.node.output}
\alias{set.node.output}

\title{Set Nodes as Outputs of Their Home Class}

\description{
Designate one or more nodes as output nodes of their home class.  Output nodes
expose internal results so they can be connected externally through the instance
interface.
}

\usage{
set.node.output(class, nodes)
}

\arguments{
  \item{class}{an RHugin class containing the nodes to be designated as outputs.}
  \item{nodes}{a character vector naming one or more nodes in \code{class}.}
}

\details{
A node may be marked as an output if it is not an instance node and is not already
an input node.  When a node is designated as an output, output clones are
automatically created for all existing class instances. This ensures that users of
the class can connect to its outputs through the clones.

For DBN classes, output nodes must not belong to a class containing temporal
clones.

Removing an output node deletes it from the interface and automatically removes
all associated output clones (and any downstream clones recursively).  It is most
efficient to specify the interface of a class before creating instances of it.
}

\value{
A \code{NULL} value is invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_node_add_to_outputs}.
}

\seealso{
  \code{\link{get.class.outputs}} to retrieve the output nodes of a class;
  \code{\link{set.node.input}} to designate nodes as inputs;
  \code{\link{hugin.class.instance}} to create instances whose output clones are exposed.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
add.class.node(c1, "B", states = c("b1", "b2"))

# Mark B as an output node
set.node.output(c1, "B")

outputs <- get.class.outputs(c1)
}

\keyword{programming}
