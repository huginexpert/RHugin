\name{get.class.inputs}
\alias{get.class.inputs}

\title{Get the Input Nodes of a Class}

\description{
Retrieve the list of input nodes associated with an RHugin OOBN class.  The
input nodes form part of the interface of the class and are used to link
instances of the class to other class instances.
}

\usage{
get.class.inputs(class)
}

\arguments{
  \item{class}{an RHugin class.}
}

\details{
Nodes in a class are designated as input nodes via \code{\link{set.node.input}}.
An input node must not be an instance node, an output node, or have parents.  The
input nodes define what external information is required to instantiate the class.
}

\value{
A list containing the input nodes of \code{class}.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_get_inputs}.
}

\seealso{
  \code{\link{set.node.input}} to designate a node as an input;
  \code{\link{get.class.outputs}} to retrieve the output nodes of a class;
  \code{\link{hugin.class}} to create a class.
}

\examples{
cc <- hugin.class.collection()
c1 <- hugin.class(cc, "myClass")
add.class.node(c1, "A", states = c("a1", "a2"))
add.class.node(c1, "B", states = c("b1", "b2"))

# Mark A as an input node
set.node.input(c1, "A")

# Retrieve inputs
inputs <- get.class.inputs(c1)
}

\keyword{programming}
