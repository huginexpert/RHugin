\name{hugin.class.instance}
\alias{hugin.class.instance}

\title{Create an Instance of a Class}

\description{
Create an instance of an RHugin OOBN class within a container class.  An
instance node representing the class instance is added to the container class,
and output clones corresponding to the output nodes of the instantiated class
are created automatically.
}

\usage{
hugin.class.instance(classPeer, classToInstance, instanceName)
}

\arguments{
  \item{classPeer}{an RHugin class that will contain the new instance node
    (the container class).}
  \item{classToInstance}{an RHugin class to be instantiated.}
  \item{instanceName}{a character string specifying the name of the instance
    node in the container class.}
}

\details{
Classes serve as reusable templates that can be instantiated within other
classes.  When a class is instantiated, an instance node of category
\dQuote{instance} is created in the container class.  Additionally, for every
output node declared in \code{classToInstance}, an output clone is created in
the container class with a name formed by concatenating \code{instanceName} and
the original output node name (separated by an underscore).

Instance nodes define a \dQuote{part-of} hierarchy among classes: classes
containing instances of some class \code{C} are parents of \code{C}.  This
hierarchy must form an acyclic directed graph --- attempting to create a cycle
will cause the function to fail.

Both \code{classPeer} and \code{classToInstance} must belong to the same class
collection.  Deleting an instance node (with \code{\link{h_node_delete}}) also
removes all associated output clones.
}

\value{
A single-element vector containing the instance node pointer, invisibly returned.
}

\references{
HUGIN API Reference Manual \url{http://download.hugin.com/webdocs/manuals/api-manual.pdf}:
\code{h_class_new_instance}, \code{h_node_set_name}, and \code{h_node_get_output}.
}

\seealso{
  \code{\link{class.get.instances}} to retrieve all instances of a class;
  \code{\link{set.instance.input}} to connect actual nodes to formal inputs
    of an instance;
  \code{\link{get.instance.class}} to retrieve the home class of an instance node;
  \code{\link{set.node.output}} to designate output nodes in a class;
  \code{\link{hugin.domain.class}} to create a runtime domain from a class.
}

\examples{
cc <- hugin.class.collection()

# Create a reusable class with an output node
c1 <- hugin.class(cc, "FruitClass")
add.class.node(c1, "Apple", states = c("yes", "no"))
set.node.output(c1, "Apple")

# Create another class that expects a formal input.
# (Its state space must match the actual node supplying it.)
c2 <- hugin.class(cc, "Receiver")
add.class.node(c2, "Count", states = c("yes", "no"))
set.node.input(c2, "Count")

# Instantiate both classes within a container
main <- hugin.class(cc, "Main")
hugin.class.instance(main, c1, "FruitBox")
hugin.class.instance(main, c2, "Counter")

# Connect the actual clone FruitBox_Apple to the formal input Count.
set.instance.input(main, "FruitBox_Apple", "Counter.Count")
}

\keyword{programming}
